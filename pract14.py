import numpy as np

def board():
    return np.full((3, 3), " ", dtype='<U1')

def is_board_full(board):
    return " " not in board

def check_winner(board, symbol):
    for i in range(3):
        if np.all(board[i, :] == symbol) or np.all(board[:, i] == symbol):
            return True
    if np.all(np.diag(board) == symbol) or np.all(np.diag(np.fliplr(board)) == symbol):
        return True
    return False

def moveofplayer1(board):
    print("\nPlayer 1 (Bot 'o') is thinking...")
    

    if board[0, 0] == " ":
        board[0, 0] = "o"
        return True
    

    elif board[0, 2] == " ":
        board[0, 2] = "o"
        return True
    
    else:
        for val in range(1, 10):
            row, col = (val - 1) // 3, (val - 1) % 3
            if board[row, col] == " ":
                board[row, col] = "o"
                return True
    return False

def moveofplayer2(board):
    print("\nPlayer 2 (-) turn")
    try:
        val = int(input("Choose 1-9: "))
        row, col = (val - 1) // 3, (val - 1) % 3
        if board[row, col] == " ":
            board[row, col] = "-"
            return True
        else:
            print("Position taken!")
    except (ValueError, IndexError):
        print("Invalid input! Enter 1-9.")
    return False

board_arr = board()
current_player = "o"
game_over = False

while not is_board_full(board_arr):
    print("\n", board_arr)
    
    if current_player == "o":
        if moveofplayer1(board_arr):
            if check_winner(board_arr, "o"):
                print("\n", board_arr)
                print(" Player 1 (o) wins!")
                game_over = True
                break
            current_player = "-"
    else:
        if moveofplayer2(board_arr):
            if check_winner(board_arr, "-"):
                print("\n", board_arr)
                print(" Player 2 (-) wins!")
                game_over = True
                break
            current_player = "o"

if not game_over:
    print("\n", board_arr)
    print("It's a draw!")