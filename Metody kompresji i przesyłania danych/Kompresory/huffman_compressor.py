"""
Huffman Encoding File Compressor

Author: Kacper Strąk

Usage: python huffman_compressor.py <input_file>    
"""

import heapq
import math
import sys
import os
from collections import defaultdict
from typing import Dict, Optional, Tuple


class HuffmanNode:
    """Represents a node in the Huffman coding tree."""
    
    def __init__(self, character: Optional[str], frequency: int):
        self.character = character
        self.frequency = frequency
        self.left_child: Optional[HuffmanNode] = None
        self.right_child: Optional[HuffmanNode] = None

    def __lt__(self, other: 'HuffmanNode') -> bool:
        """Comparison operator for priority queue ordering."""
        return self.frequency < other.frequency


def create_frequency_map(input_data: str) -> Dict[str, int]:
    """Generate character frequency distribution from input data."""
    frequency_dist = defaultdict(int)
    for char in input_data:
        frequency_dist[char] += 1
    return frequency_dist


def construct_priority_queue(freq_map: Dict[str, int]) -> list:
    """Create and return a priority queue of Huffman nodes."""
    heap = []
    for char, freq in freq_map.items():
        heapq.heappush(heap, HuffmanNode(char, freq))
    return heap


def build_encoding_tree(priority_queue: list) -> Optional[HuffmanNode]:
    """Construct Huffman encoding tree from priority queue."""
    while len(priority_queue) > 1:
        left = heapq.heappop(priority_queue)
        right = heapq.heappop(priority_queue)
        
        merged_node = HuffmanNode(None, left.frequency + right.frequency)
        merged_node.left_child = left
        merged_node.right_child = right
        
        heapq.heappush(priority_queue, merged_node)
    
    return priority_queue[0] if priority_queue else None


def generate_encoding_mappings(root: HuffmanNode) -> Dict[str, str]:
    """Generate binary codes for each character from Huffman tree."""
    code_map = {}
    
    def traverse_tree(node: Optional[HuffmanNode], current_code: str) -> None:
        if node is None:
            return
        
        if node.character is not None:
            code_map[node.character] = current_code
            return
        
        traverse_tree(node.left_child, current_code + '0')
        traverse_tree(node.right_child, current_code + '1')
    
    traverse_tree(root, '')
    return code_map


def compute_compression_metrics(
    freq_map: Dict[str, int],
    code_map: Dict[str, str],
    total_chars: int
) -> Tuple[float, float, float]:
    """Calculate compression statistics including entropy and efficiency."""
    avg_code_length = 0.0
    information_entropy = 0.0

    for char, freq in freq_map.items():
        code_length = len(code_map.get(char, ''))
        avg_code_length += freq * code_length
        
        probability = freq / total_chars
        if probability > 0:
            information_entropy -= probability * math.log2(probability)

    avg_code_length /= total_chars
    coding_efficiency = (information_entropy / avg_code_length 
                        if avg_code_length > 0 else 0.0)

    return avg_code_length, information_entropy, coding_efficiency


def perform_data_encoding(
    input_data: str, 
    encoding_map: Dict[str, str]
) -> str:
    """Encode input data using generated Huffman codes."""
    return ''.join(encoding_map[char] for char in input_data)


def main() -> None:
    """Main program execution flow."""
    if len(sys.argv) < 2:
        print("Usage: python huffman_compressor.py <input_file>")
        sys.exit(1)

    input_path = sys.argv[1]
    if not os.path.isfile(input_path):
        print(f"Error: Input file '{input_path}' not found")
        sys.exit(1)

    base_filename = os.path.splitext(input_path)[0]
    output_path = base_filename + '.huf'

    try:
        with open(input_path, 'r', encoding='utf-8') as file:
            input_data = file.read()
    except IOError as e:
        print(f"File read error: {str(e)}")
        sys.exit(1)

    if not input_data:
        open(output_path, 'w').close()
        print("Huffman - Average code length: 0.0000")
        print("Huffman - Entropy: 0.0000")
        print("Huffman - Efficiency: 0.0000")
        return

    frequency_data = create_frequency_map(input_data)
    priority_queue = construct_priority_queue(frequency_data)
    tree_root = build_encoding_tree(priority_queue)
    encoding_map = generate_encoding_mappings(tree_root)
    
    total_characters = len(input_data)
    avg_len, entropy, efficiency = compute_compression_metrics(
        frequency_data, encoding_map, total_characters
    )

    print(f"Huffman - Average code length: {avg_len:.4f}")
    print(f"Huffman - Entropy: {entropy:.4f}")
    print(f"Huffman - Efficiency: {efficiency:.4f}")

    encoded_data = perform_data_encoding(input_data, encoding_map)
    
    try:
        with open(output_path, 'w') as output_file:
            output_file.write(encoded_data)
    except IOError as e:
        print(f"File write error: {str(e)}")
        sys.exit(1)


if __name__ == '__main__':
    main()
