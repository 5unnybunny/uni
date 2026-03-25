"""
Shannon-Fano Text Compression Implementation

Author: Kacper Strąk

Usage: python shannon_fano_compressor.py <input_file>
"""

import math
import sys
import os
from collections import defaultdict
from typing import Dict, List, Tuple


def calculate_frequencies(data: str) -> Dict[str, int]:
    """Calculate character frequencies in the input data."""
    frequency_map = defaultdict(int)
    for char in data:
        frequency_map[char] += 1
    return frequency_map


def sort_symbols(frequency_map: Dict[str, int]) -> List[Tuple[str, int]]:
    """Sort symbols by descending frequency, then ascending character."""
    return sorted(frequency_map.items(), key=lambda x: (-x[1], x[0]))


def build_shannon_fano_tree(
    symbols: List[Tuple[str, int]], 
    prefix: str, 
    code_map: Dict[str, str]
) -> None:
    """
    Recursively build Shannon-Fano codes using frequency-sorted symbols.
    
    Args:
        symbols: List of (character, frequency) tuples sorted by frequency
        prefix: Current code prefix for this recursion branch
        code_map: Dictionary to store character-to-code mappings
    """
    if len(symbols) == 1:
        char, _ = symbols[0]
        code_map[char] = prefix
        return
    if not symbols:
        return

    # Calculate optimal split point for balanced code distribution
    total_freq = sum(freq for _, freq in symbols)
    target = total_freq / 2
    cumulative = 0
    split_idx = 0
    min_diff = float('inf')

    for idx, (char, freq) in enumerate(symbols):
        cumulative += freq
        current_diff = abs(cumulative - target)
        if current_diff < min_diff:
            min_diff = current_diff
            split_idx = idx + 1

    # Recursively process left and right partitions
    build_shannon_fano_tree(symbols[:split_idx], prefix + '0', code_map)
    build_shannon_fano_tree(symbols[split_idx:], prefix + '1', code_map)


def calculate_statistics(
    frequency_map: Dict[str, int], 
    code_map: Dict[str, str], 
    total_chars: int
) -> Tuple[float, float, float]:
    """Calculate compression statistics."""
    avg_length = 0.0
    entropy = 0.0

    for char, freq in frequency_map.items():
        code = code_map.get(char, '')
        avg_length += freq * len(code)
        probability = freq / total_chars
        if probability > 0:
            entropy -= probability * math.log2(probability)

    avg_length /= total_chars
    efficiency = entropy / avg_length if avg_length > 0 else 0.0

    return avg_length, entropy, efficiency


def compress_data(data: str, code_map: Dict[str, str]) -> str:
    """Encode input data using generated code map."""
    return ''.join(code_map[char] for char in data)


def main():
    """Main program execution flow."""
    if len(sys.argv) < 2:
        print("Usage: python shannon_fano_compressor.py <input_file>")
        sys.exit(1)

    input_path = sys.argv[1]
    if not os.path.exists(input_path):
        print(f"Error: Input file '{input_path}' not found")
        sys.exit(1)

    base_name = os.path.splitext(input_path)[0]
    output_path = base_name + '.sf'

    try:
        with open(input_path, 'r', encoding='utf-8') as input_file:
            input_data = input_file.read()
    except IOError as e:
        print(f"File read error: {str(e)}")
        sys.exit(1)

    # Handle empty input file case
    if not input_data:
        open(output_path, 'w').close()
        print("Shannon-Fano - Average code length: 0.0000")
        print("Shannon-Fano - Entropy: 0.0000")
        print("Shannon-Fano - Efficiency: 0.0000")
        return

    # Processing pipeline
    frequency_data = calculate_frequencies(input_data)
    sorted_symbols = sort_symbols(frequency_data)
    char_codes = {}
    
    build_shannon_fano_tree(sorted_symbols, '', char_codes)
    
    total_chars = len(input_data)
    avg_len, entropy, efficiency = calculate_statistics(
        frequency_data, char_codes, total_chars
    )
    
    # Format and display results
    print(f"Shannon-Fano - Average code length: {avg_len:.4f}")
    print(f"Shannon-Fano - Entropy: {entropy:.4f}")
    print(f"Shannon-Fano - Efficiency: {efficiency:.4f}")
    
    # Write compressed data
    encoded_data = compress_data(input_data, char_codes)
    try:
        with open(output_path, 'w') as output_file:
            output_file.write(encoded_data)
    except IOError as e:
        print(f"File write error: {str(e)}")
        sys.exit(1)


if __name__ == '__main__':
    main()
