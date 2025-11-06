
import os
import pandas as pd
import warnings

warnings.simplefilter(action='ignore', category=UserWarning)

def printTable(connection, query):
    """Dada uma select query, printa a tabela"""
    table = pd.read_sql(query, connection)
    print(table)


def printInstructions():
    """Printa as instruções no terminal"""
    print("------- YOUTUBE DB ------\n")
    print("* Operações disponíveis *")
    print("1 - Nomes dos usuários que curtiram ao menos 3 publicações sobre minecraft")
    print("2 - Nomes dos criadores de conteúdo que tem ao menos 3 publicações sobre minecraft")
    print("3 - Para cada conta que possui pelo menos uma canal, o faturamento total da conta")
    print("4 - Canais de criadores de conteúdo que possuem no mínimo 5 vídeos monetizados")
    print("5 - Playlists que listam apenas vídeos com legenda em inglês")
    print("6 - O vídeo mais visto de um determindado canal (informe o ID do canal)")
    print("7 - Publicações que foram curtidas por todos os inscritos do respectivo canal (autor da publicação)")
    print("8 - Títulos das lives que arrecadaram mais de um certo valor em doações (informe o valor)")
    print("9 table - Consultar table.")
    print("10 table values[] - Inserir valores na tabela.")


    print("Selecione a operacao (ou 0 para sair)")


def clear_terminal():
    """Limpa o terminal"""
    if os.name == 'nt':  # Windows
        os.system('cls')
    else:  # Linux e macOS
        os.system('clear')