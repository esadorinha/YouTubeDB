
import psycopg2
from modules import interface
from modules import commands

# Connection config
connection = psycopg2.connect(database="youtube",
                        host="localhost",
                        user="postgres",
                        password="123456789",
                        port="5432")

connection.set_session(autocommit=True)

while(True):
    interface.clear_terminal()
    interface.printInstructions()

    try:
        user_command = input("$ ")
        args = user_command.split(" ")
        command = int(args[0])
    
        # Exit option
        if command == 0:
            break

        # Query 6 or 8 options
        elif (command == 6 or command == 8) and len(args) > 1:
            interface.printTable(connection, commands.query[command].format(args[1]))

        # Select option
        elif command == 9 and len(args) > 1:
            commands.select(args[1], connection)

        # Insert option
        elif command == 10 and len(args) > 2:
            commands.insert(args[1], connection, args[2:])

        # Query options
        elif command > 0 and command < 9:
            interface.printTable(connection, commands.query[command])
        
    except (ValueError, IndexError):
        print("ERRO: Valor inválido")

    input("\nPressione ENTER para continuar...")

print("Saindo...")

connection.close()