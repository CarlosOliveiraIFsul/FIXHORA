Set UAC = CreateObject("Shell.Application")
' "runas" pede permissao de administrador
' O numero 0 no final força a janela do terminal a ficar TOTALMENTE OCULTA
UAC.ShellExecute "C:\FixHora\fix_hora.bat", "", "", "runas", 0
