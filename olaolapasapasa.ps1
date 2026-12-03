
# =====================================
# CONFIGURACION
# =====================================

$ruta = "C:\Users\Estudiante.LABLOYOLAPC17\Pictures\images (23).jfif"

if (!(Test-Path $ruta)) {
    Write-Host "No se encontro la imagen."
    exit
}

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# =====================================
# CAMBIAR FONDO
# =====================================

Add-Type @"
using System.Runtime.InteropServices;

public class Wallpaper {
    [DllImport("user32.dll", CharSet = CharSet.Auto)]
    public static extern int SystemParametersInfo(
        int uAction, int uParam, string lpvParam, int fuWinIni
    );
}
"@

[Wallpaper]::SystemParametersInfo(20, 0, $ruta, 3)

# =====================================
# MOSTRAR IMAGEN
# =====================================

$ventana = New-Object System.Windows.Forms.Form
$ventana.Text = "Mi imagen"
$ventana.Size = New-Object System.Drawing.Size(600,450)
$ventana.StartPosition = "CenterScreen"

$imagen = [System.Drawing.Image]::FromFile($ruta)

$picture = New-Object System.Windows.Forms.PictureBox
$picture.Image = $imagen
$picture.SizeMode = "Zoom"
$picture.Dock = "Fill"

$ventana.Controls.Add($picture)
$ventana.Show()

# =====================================
# CICLO AUTOMATICO
# =====================================

try {
    while ($true) {
        Start-Process notepad.exe
        Start-Sleep -Milliseconds 1

        Start-Process calc.exe
        Start-Sleep -Milliseconds 1

        Start-Process mspaint.exe
        Start-Sleep -Milliseconds 1

        Start-Process outlookcal:
        Start-Sleep -Milliseconds 1
    }
}
finally {
    $ventana.Close()
    $imagen.Dispose()
    $ventana.Dispose()
}


