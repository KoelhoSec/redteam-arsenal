function tricycles
{
    [OutputType([Reflection.Emit.ModuleBuilder])]
    Param
    (
        [Parameter(Position = 0)]
        [ValidateNotNullOrEmpty()]
        [String]
        $ModuleName = [Guid]::NewGuid().ToString()
    )
    $PnVLQsFH99 = New-Object Reflection.AssemblyName($ModuleName)
    $EeeQuhmv99 = [AppDomain]::CurrentDomain
    $OmkJOTiE99 = $EeeQuhmv99.DefineDynamicAssembly($PnVLQsFH99, 'Run')
    $jQhUDchd99 = $OmkJOTiE99.DefineDynamicModule($ModuleName, $False)
    return $jQhUDchd99
}
function func
{
    Param
    (
        [Parameter(Position = 0, Mandatory = $True)]
        [String]
        $DllName,
        [Parameter(Position = 1, Mandatory = $True)]
        [string]
        $FunctionName,
        [Parameter(Position = 2, Mandatory = $True)]
        [Type]
        $ReturnType,
        [Parameter(Position = 3)]
        [Type[]]
        $ParameterTypes,
        [Parameter(Position = 4)]
        [Runtime.InteropServices.CallingConvention]
        $NativeCallingConvention,
        [Parameter(Position = 5)]
        [Runtime.InteropServices.CharSet]
        $Charset,
        [Switch]
        $SetLastError
    )
    $fmiUwtuE99 = @{
        DllName = $DllName
        FunctionName = $FunctionName
        ReturnType = $ReturnType
    }
    if ($ParameterTypes) { $fmiUwtuE99['ParameterTypes'] = $ParameterTypes }
    if ($NativeCallingConvention) { $fmiUwtuE99['NativeCallingConvention'] = $NativeCallingConvention }
    if ($Charset) { $fmiUwtuE99['Charset'] = $Charset }
    if ($SetLastError) { $fmiUwtuE99['SetLastError'] = $SetLastError }
    New-Object PSObject -Property $fmiUwtuE99
}
function boozers
{
    [OutputType([Hashtable])]
    Param(
        [Parameter(Mandatory = $True, ValueFromPipelineByPropertyName = $True)]
        [String]
        $DllName,
        [Parameter(Mandatory = $True, ValueFromPipelineByPropertyName = $True)]
        [String]
        $FunctionName,
        [Parameter(Mandatory = $True, ValueFromPipelineByPropertyName = $True)]
        [Type]
        $ReturnType,
        [Parameter(ValueFromPipelineByPropertyName = $True)]
        [Type[]]
        $ParameterTypes,
        [Parameter(ValueFromPipelineByPropertyName = $True)]
        [Runtime.InteropServices.CallingConvention]
        $NativeCallingConvention = [Runtime.InteropServices.CallingConvention]::StdCall,
        [Parameter(ValueFromPipelineByPropertyName = $True)]
        [Runtime.InteropServices.CharSet]
        $Charset = [Runtime.InteropServices.CharSet]::Auto,
        [Parameter(ValueFromPipelineByPropertyName = $True)]
        [Switch]
        $SetLastError,
        [Parameter(Mandatory = $True)]
        [Reflection.Emit.ModuleBuilder]
        $Module,
        [ValidateNotNull()]
        [String]
        $Namespace = ''
    )
    BEGIN
    {
        $dIYJUiUQ99 = @{}
    }
    PROCESS
    {
        if (!$dIYJUiUQ99.ContainsKey($DllName))
        {
            if ($Namespace)
            {
                $dIYJUiUQ99[$DllName] = $Module.DefineType("$Namespace.$DllName", 'Public,BeforeFieldInit')
            }
            else
            {
                $dIYJUiUQ99[$DllName] = $Module.DefineType($DllName, 'Public,BeforeFieldInit')
            }
        }
        $PMBpAHli99 = $dIYJUiUQ99[$DllName].DefineMethod(
            $FunctionName,
            'Public,Static,PinvokeImpl',
            $ReturnType,
            $ParameterTypes)
        $i = 1
        foreach($NughkWMo99 in $ParameterTypes)
        {
            if ($NughkWMo99.IsByRef)
            {
                [void] $PMBpAHli99.DefineParameter($i, 'Out', $null)
            }
            $i++
        }
        $nvBWVuEz99 = [Runtime.InteropServices.DllImportAttribute]
        $qFxNMjIn99 = $nvBWVuEz99.GetField('SetLastError')
        $KQFMIVrS99 = $nvBWVuEz99.GetField('CallingConvention')
        $AMlTfWMg99 = $nvBWVuEz99.GetField('CharSet')
        if ($SetLastError) { $NGeTbLRs99 = $True } else { $NGeTbLRs99 = $False }
        $Constructor = [Runtime.InteropServices.DllImportAttribute].GetConstructor([String])
        $adeOeriT99 = New-Object Reflection.Emit.CustomAttributeBuilder($Constructor,
            $DllName, [Reflection.PropertyInfo[]] @(), [Object[]] @(),
            [Reflection.FieldInfo[]] @($qFxNMjIn99, $KQFMIVrS99, $AMlTfWMg99),
            [Object[]] @($NGeTbLRs99, ([Runtime.InteropServices.CallingConvention] $NativeCallingConvention), ([Runtime.InteropServices.CharSet] $Charset)))
        $PMBpAHli99.SetCustomAttribute($adeOeriT99)
    }
    END
    {
        $zLXbEPOD99 = @{}
        foreach ($Key in $dIYJUiUQ99.Keys)
        {
            $Type = $dIYJUiUQ99[$Key].CreateType()
            
            $zLXbEPOD99[$Key] = $Type
        }
        return $zLXbEPOD99
    }
}
function field
{
    Param
    (
        [Parameter(Position = 0, Mandatory = $True)]
        [UInt16]
        $NTLUmIYJ99,
        
        [Parameter(Position = 1, Mandatory = $True)]
        [Type]
        $Type,
        
        [Parameter(Position = 2)]
        [UInt16]
        $FBKtPYXr99,
        
        [Object[]]
        $MarshalAs
    )
    @{
        Position = $NTLUmIYJ99
        Type = $Type -as [Type]
        Offset = $FBKtPYXr99
        MarshalAs = $MarshalAs
    }
}
function wangling
{
    [OutputType([Type])]
    Param
    (
        [Parameter(Position = 1, Mandatory = $True)]
        [Reflection.Emit.ModuleBuilder]
        $Module,
        [Parameter(Position = 2, Mandatory = $True)]
        [ValidateNotNullOrEmpty()]
        [String]
        $EnmbeyGA99,
        [Parameter(Position = 3, Mandatory = $True)]
        [ValidateNotNullOrEmpty()]
        [Hashtable]
        $YDPKiaMh99,
        [Reflection.Emit.PackingSize]
        $ameZJgcf99 = [Reflection.Emit.PackingSize]::Unspecified,
        [Switch]
        $HDHwEdgP99
    )
    [Reflection.TypeAttributes] $DWSajZbb99 = 'AnsiClass,
        Class,
        Public,
        Sealed,
        BeforeFieldInit'
    if ($HDHwEdgP99)
    {
        $DWSajZbb99 = $DWSajZbb99 -bor [Reflection.TypeAttributes]::ExplicitLayout
    }
    else
    {
        $DWSajZbb99 = $DWSajZbb99 -bor [Reflection.TypeAttributes]::SequentialLayout
    }
    $MFtXfAZh99 = $Module.DefineType($EnmbeyGA99, $DWSajZbb99, [ValueType], $ameZJgcf99)
    $HOoTwVOQ99 = [Runtime.InteropServices.MarshalAsAttribute].GetConstructors()[0]
    $TKcRgUPz99 = @([Runtime.InteropServices.MarshalAsAttribute].GetField('SizeConst'))
    $AQeBjvnl99 = New-Object Hashtable[]($YDPKiaMh99.Count)
    foreach ($Field in $YDPKiaMh99.Keys)
    {
        $Index = $YDPKiaMh99[$Field]['Position']
        $AQeBjvnl99[$Index] = @{FieldName = $Field; Properties = $YDPKiaMh99[$Field]}
    }
    foreach ($Field in $AQeBjvnl99)
    {
        $dQqdHpQO99 = $Field['FieldName']
        $gplZbkxX99 = $Field['Properties']
        $FBKtPYXr99 = $gplZbkxX99['Offset']
        $Type = $gplZbkxX99['Type']
        $MarshalAs = $gplZbkxX99['MarshalAs']
        $kSIoFoPn99 = $MFtXfAZh99.DefineField($dQqdHpQO99, $Type, 'Public')
        if ($MarshalAs)
        {
            $ZyuYMLAM99 = $MarshalAs[0] -as ([Runtime.InteropServices.UnmanagedType])
            if ($MarshalAs[1])
            {
                $Size = $MarshalAs[1]
                $ksaCMROh99 = New-Object Reflection.Emit.CustomAttributeBuilder($HOoTwVOQ99,
                    $ZyuYMLAM99, $TKcRgUPz99, @($Size))
            }
            else
            {
                $ksaCMROh99 = New-Object Reflection.Emit.CustomAttributeBuilder($HOoTwVOQ99, [Object[]] @($ZyuYMLAM99))
            }
            
            $kSIoFoPn99.SetCustomAttribute($ksaCMROh99)
        }
        if ($HDHwEdgP99) { $kSIoFoPn99.SetOffset($FBKtPYXr99) }
    }
    $rqnpYKIk99 = $MFtXfAZh99.DefineMethod('GetSize',
        'Public, Static',
        [Int],
        [Type[]] @())
    $zClisGlU99 = $rqnpYKIk99.GetILGenerator()
    $zClisGlU99.Emit([Reflection.Emit.OpCodes]::Ldtoken, $MFtXfAZh99)
    $zClisGlU99.Emit([Reflection.Emit.OpCodes]::Call,
        [Type].GetMethod('GetTypeFromHandle'))
    $zClisGlU99.Emit([Reflection.Emit.OpCodes]::Call,
        [Runtime.InteropServices.Marshal].GetMethod('SizeOf', [Type[]] @([Type])))
    $zClisGlU99.Emit([Reflection.Emit.OpCodes]::Ret)
    $khrMizeL99 = $MFtXfAZh99.DefineMethod('op_Implicit',
        'PrivateScope, Public, Static, HideBySig, SpecialName',
        $MFtXfAZh99,
        [Type[]] @([IntPtr]))
    $SMUuLbnH99 = $khrMizeL99.GetILGenerator()
    $SMUuLbnH99.Emit([Reflection.Emit.OpCodes]::Nop)
    $SMUuLbnH99.Emit([Reflection.Emit.OpCodes]::Ldarg_0)
    $SMUuLbnH99.Emit([Reflection.Emit.OpCodes]::Ldtoken, $MFtXfAZh99)
    $SMUuLbnH99.Emit([Reflection.Emit.OpCodes]::Call,
        [Type].GetMethod('GetTypeFromHandle'))
    $SMUuLbnH99.Emit([Reflection.Emit.OpCodes]::Call,
        [Runtime.InteropServices.Marshal].GetMethod('PtrToStructure', [Type[]] @([IntPtr], [Type])))
    $SMUuLbnH99.Emit([Reflection.Emit.OpCodes]::Unbox_Any, $MFtXfAZh99)
    $SMUuLbnH99.Emit([Reflection.Emit.OpCodes]::Ret)
    $MFtXfAZh99.CreateType()
}
function chickadee {
    
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $True)] 
        [String] 
        $LDWqUnkZ99,
        
        [Switch]
        $RPC
    )
    
    if ($RPC){
        $OvAMpqYr99 = @{
                        namespace = 'root\cimv2'
                        Class = 'win32_ComputerSystem'
                        ComputerName = $Name
                        ErrorAction = 'Stop'
                      }
        if ($piIRGccQ99 -ne $null)
        {
            $OvAMpqYr99.Credential = $piIRGccQ99
        }
        try
        {
            Get-WmiObject @WMIParameters
        }
        catch { 
            Write-Verbose -Message 'Could not connect via WMI'
        } 
    }
    else{
        Test-Connection -ComputerName $LDWqUnkZ99 -count 1 -Quiet
    }
}
function chevron {
    [CmdletBinding()]
    param( 
        [Array]$Array 
    )
    Begin{}
    Process{
        $len = $Array.Length
        while($len){
            $i = Get-Random ($len --)
            $tmp = $Array[$len]
            $Array[$len] = $Array[$i]
            $Array[$i] = $tmp
        }
        $Array;
    }
}
function syncs {
    
    [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
}
function fatty {
    
    [CmdletBinding()]
    param(
        [Switch]
        $Base
    )
    
    if ($Base){
        $temp = [string] ([adsi]'').distinguishedname -replace 'DC=','' -replace ',','.'
        $parts = $temp.split('.')
        $parts[0..($parts.length-2)] -join '.'
    }
    else{
        ([adsi]'').distinguishedname -replace 'DC=','' -replace ',','.'
    }
}
function bracelets {
    
    [CmdletBinding()]
    Param (
        [string]
        $vGMaNUix99 = '*',
        [string]
        $SPN = '*',
        [string]
        $ZfRzlYRj99 = '*',
        [string]
        $ZvhYzirR99 = '*',
        [Switch]
        $gDNQCfPb99,
        [string]
        $EeeQuhmv99
    )
    if ($EeeQuhmv99){
        try{
            $KXPxeSIR99 = ([Array](Get-NetDomainControllers))[0].Name
        }
        catch{
            $KXPxeSIR99 = $Null
        }
        try {
            $dn = "DC=$($EeeQuhmv99.Replace('.', ',DC='))"
            if($KXPxeSIR99){
                $xskHbVYn99 = New-Object System.DirectoryServices.DirectorySearcher([ADSI]"LDAP://$KXPxeSIR99/$dn") 
            }
            else{
                $xskHbVYn99 = New-Object System.DirectoryServices.DirectorySearcher([ADSI]"LDAP://$dn") 
            }
            if ($ZvhYzirR99 -ne '*'){
                $xskHbVYn99.filter="(&(objectClass=Computer)(dnshostname=$vGMaNUix99)(operatingsystem=$ZfRzlYRj99)(operatingsystemservicepack=$ZvhYzirR99)(servicePrincipalName=$SPN))"
            }
            else{
                $xskHbVYn99.filter="(&(objectClass=Computer)(dnshostname=$vGMaNUix99)(operatingsystem=$ZfRzlYRj99)(servicePrincipalName=$SPN))"
            }
            
        }
        catch{
            Write-Warning "The specified domain $EeeQuhmv99 does not exist, could not be contacted, or there isn't an existing trust."
        }
    }
    else{
        if ($ZvhYzirR99 -ne '*'){
            $xskHbVYn99 = [adsisearcher]"(&(objectClass=Computer)(dnshostname=$vGMaNUix99)(operatingsystem=$ZfRzlYRj99)(operatingsystemservicepack=$ZvhYzirR99)(servicePrincipalName=$SPN))"
        }
        else{
            $xskHbVYn99 = [adsisearcher]"(&(objectClass=Computer)(dnshostname=$vGMaNUix99)(operatingsystem=$ZfRzlYRj99)(servicePrincipalName=$SPN))"
        }
    }
    
    if ($xskHbVYn99){
        
        $xskHbVYn99.PageSize = 200
        
        $xskHbVYn99.FindAll() | ForEach-Object {
            if ($gDNQCfPb99){
                $_.properties
            }
            else{
                $_.properties.dnshostname
            }
        }
    }
}
function spars {
    
    [CmdletBinding()]
    param(
        [string]
        $vGMaNUix99 = 'localhost'
    )
    
    If ($PSBoundParameters['Debug']) {
        $PuuAWtfi99 = 'Continue'
    }
    
    $LngVKlLy99 = 1
    $LLeyasCJ99 = [IntPtr]::Zero
    $AywHnABk99 = 0
    $RzUXhjRQ99 = 0
    $xnCVuNmQ99 = 0
    $pSIKsMEr99 = $AcbFikSY99::NetShareEnum($vGMaNUix99, $LngVKlLy99,[ref]$LLeyasCJ99,-1,[ref]$AywHnABk99,[ref]$RzUXhjRQ99,[ref]$xnCVuNmQ99)
    $FBKtPYXr99 = $LLeyasCJ99.ToInt64()
    
    Write-Debug "spars result: $pSIKsMEr99"
    
    if (($pSIKsMEr99 -eq 0) -and ($FBKtPYXr99 -gt 0)) {
        
        $exhbldSQ99 = $bBDIuNAl99::GetSize()
        
        for ($i = 0; ($i -lt $AywHnABk99); $i++){
            $qTRnVknv99 = New-Object system.Intptr -ArgumentList $FBKtPYXr99
            $Info = $qTRnVknv99 -as $bBDIuNAl99
            $Info | Select-Object *
            $FBKtPYXr99 = $qTRnVknv99.ToInt64()
            $FBKtPYXr99 += $exhbldSQ99
        }
        $AcbFikSY99::NetApiBufferFree($LLeyasCJ99) | Out-Null
    }
    else 
    {
        switch ($pSIKsMEr99) {
            (5)           {Write-Debug 'The user does not have access to the requested information.'}
            (124)         {Write-Debug 'The value specified for the level parameter is not valid.'}
            (87)          {Write-Debug 'The specified parameter is not valid.'}
            (234)         {Write-Debug 'More entries are available. Specify a large enough buffer to receive all entries.'}
            (8)           {Write-Debug 'Insufficient memory is available.'}
            (2312)        {Write-Debug 'A session does not exist with the computer name.'}
            (2351)        {Write-Debug 'The computer name is not valid.'}
            (2221)        {Write-Debug 'Username not found.'}
            (53)          {Write-Debug 'Hostname could not be found'}
        }
    }
}
function Ronald {
    
    [CmdletBinding()]
    param(
        [string]
        $GkFRzafv99,
        [Switch]
        $IDjYjMCh99,
        [Switch]
        $YhflQarI99,
        [Switch]
        $SKLCXsza99,
        [Switch]
        $Ping,
        [Switch]
        $cawYkBUz99,
        [Switch]
        $CTegNIcC99,
        [Switch]
        $eXwTPSFH99,
        [UInt32]
        $Delay = 0,
        [double]
        $MuCYISEz99 = .3,
        [String]
        $EeeQuhmv99
    )
    
    If ($PSBoundParameters['Debug']) {
        $PuuAWtfi99 = 'Continue'
    }
    
    [String[]] $iTfvSahY99 = @('')
    
    if ($YhflQarI99){
        $iTfvSahY99 = $iTfvSahY99 + "PRINT$"
    }
    if ($SKLCXsza99){
        $iTfvSahY99 = $iTfvSahY99 + "IPC$"
    }
    if ($IDjYjMCh99){
        $iTfvSahY99 = @('', "ADMIN$", "IPC$", "C$", "PRINT$")
    }
    
    $MpaZjJbX99 = New-Object System.Random
    
    $mTGSNeSZ99 = syncs
    
    if($EeeQuhmv99){
        $jZgtxFRz99 = $EeeQuhmv99
    }
    else{
        $jZgtxFRz99 = fatty
    }
    
    Write-Verbose "[*] Running ShareFinder on domain $jZgtxFRz99 with delay of $Delay"
    $oYkdzXDm99 = @()
    if($GkFRzafv99){
        if (Test-Path -Path $GkFRzafv99){
            $oYkdzXDm99 = Get-Content -Path $GkFRzafv99
        }
        else {
            Write-Warning "`r`n[!] Input file '$GkFRzafv99' doesn't exist!`r`n"
            return $null
        }
    }
    else{
        Write-Verbose "[*] Querying domain $jZgtxFRz99 for hosts...`r`n"
        $oYkdzXDm99 = bracelets -EeeQuhmv99 $jZgtxFRz99
    }
    
    $oYkdzXDm99 = chevron $oYkdzXDm99
    
    if (($oYkdzXDm99 -eq $null) -or ($oYkdzXDm99.Count -eq 0)){
        Write-Warning "`r`n[!] No hosts found!"
        return $null
    }
    else{
        
        $jIcfqcgo99 = 0
        
        foreach ($LDWqUnkZ99 in $oYkdzXDm99){
            
            $jIcfqcgo99 = $jIcfqcgo99 + 1
            
            Write-Verbose "[*] Enumerating server $LDWqUnkZ99 ($jIcfqcgo99 of $($oYkdzXDm99.count))"
            
            if ($LDWqUnkZ99 -ne ''){
                Start-Sleep -Seconds $MpaZjJbX99.Next((1-$MuCYISEz99)*$Delay, (1+$MuCYISEz99)*$Delay)
                
                $up = $true
                if(-not $cawYkBUz99){
                    $up = chickadee -LDWqUnkZ99 $LDWqUnkZ99
                }
                if($up){
                    $aFtnwHbE99 = spars -vGMaNUix99 $LDWqUnkZ99
                    foreach ($share in $aFtnwHbE99) {
                        Write-Debug "[*] Server share: $share"
                        $VTEVEaSp99 = $share.shi1_netname
                        $PWPEvfHD99 = $share.shi1_remark
                        $path = '\\'+$LDWqUnkZ99+'\'+$VTEVEaSp99
                        if (($VTEVEaSp99) -and ($VTEVEaSp99.trim() -ne '')){
                            
                            if($eXwTPSFH99){
                                if($VTEVEaSp99.ToUpper() -eq "ADMIN$"){
                                    try{
                                        $f=[IO.Directory]::GetFiles($path)
                                        "\\$LDWqUnkZ99\$VTEVEaSp99 `t- $PWPEvfHD99"
                                    }
                                    catch {}
                                }
                            }
                            
                            elseif ($iTfvSahY99 -notcontains $VTEVEaSp99.ToUpper()){
                                if($CTegNIcC99){
                                    try{
                                        $f=[IO.Directory]::GetFiles($path)
                                        "\\$LDWqUnkZ99\$VTEVEaSp99 `t- $PWPEvfHD99"
                                    }
                                    catch {}
                                }
                                else{
                                    "\\$LDWqUnkZ99\$VTEVEaSp99 `t- $PWPEvfHD99"
                                }
                            } 
                            
                        }
                        
                    }
                }
                
            }
            
        }
    }
}
function chats {
    
    [CmdletBinding()]
    param(
        [string]
        $GkFRzafv99,
        [string[]]
        $iTfvSahY99 = @(),
        [Switch]
        $cawYkBUz99,
        [Switch]
        $CTegNIcC99,
        [Switch]
        $eXwTPSFH99,
        [String]
        $EeeQuhmv99,
        [Int]
        $WOnFtjSs99 = 10
    )
    
    If ($PSBoundParameters['Debug']) {
        $PuuAWtfi99 = 'Continue'
    }
    
    $mTGSNeSZ99 = syncs
    
    if($EeeQuhmv99){
        $jZgtxFRz99 = $EeeQuhmv99
    }
    else{
        $jZgtxFRz99 = fatty
    }
    
    Write-Verbose "[*] Running chats on domain $jZgtxFRz99 with delay of $Delay"
    $oYkdzXDm99 = @()
    if($GkFRzafv99){
        if (Test-Path -Path $GkFRzafv99){
            $oYkdzXDm99 = Get-Content -Path $GkFRzafv99
        }
        else {
            Write-Warning "`r`n[!] Input file '$GkFRzafv99' doesn't exist!`r`n"
            return $null
        }
    }
    else{
        Write-Verbose "[*] Querying domain $jZgtxFRz99 for hosts...`r`n"
        $oYkdzXDm99 = bracelets -EeeQuhmv99 $jZgtxFRz99
    }
    
    $oYkdzXDm99 = chevron $oYkdzXDm99
    
    if (($oYkdzXDm99 -eq $null) -or ($oYkdzXDm99.Count -eq 0)){
        Write-Warning "`r`n[!] No hosts found!"
        return $null
    }
    $DQhmJpnN99 = {
        param($LDWqUnkZ99, $Ping, $CTegNIcC99, $iTfvSahY99, $eXwTPSFH99)
        $up = $true
        if($Ping){
            $up = chickadee -LDWqUnkZ99 $LDWqUnkZ99
        }
        if($up){
            $aFtnwHbE99 = spars -vGMaNUix99 $LDWqUnkZ99
            foreach ($share in $aFtnwHbE99) {
                Write-Debug "[*] Server share: $share"
                $VTEVEaSp99 = $share.shi1_netname
                $PWPEvfHD99 = $share.shi1_remark
                $path = '\\'+$LDWqUnkZ99+'\'+$VTEVEaSp99
                if (($VTEVEaSp99) -and ($VTEVEaSp99.trim() -ne '')){
                    if($eXwTPSFH99){
                        if($VTEVEaSp99.ToUpper() -eq "ADMIN$"){
                            try{
                                $f=[IO.Directory]::GetFiles($path)
                                "\\$LDWqUnkZ99\$VTEVEaSp99 `t- $PWPEvfHD99"
                            }
                            catch {}
                        }
                    }
                    elseif ($iTfvSahY99 -notcontains $VTEVEaSp99.ToUpper()){
                        if($CTegNIcC99){
                            try{
                                $f=[IO.Directory]::GetFiles($path)
                                "\\$LDWqUnkZ99\$VTEVEaSp99 `t- $PWPEvfHD99"
                            }
                            catch {}
                        }
                        else{
                            "\\$LDWqUnkZ99\$VTEVEaSp99 `t- $PWPEvfHD99"
                        }
                    } 
                }
            }
        }
    }
    $kAteuUMi99 = [System.Management.Automation.Runspaces.InitialSessionState]::CreateDefault()
    $kAteuUMi99.ApartmentState = [System.Threading.Thread]::CurrentThread.GetApartmentState()
 
    $sWyooBzI99 = Get-Variable -Scope 1
 
    $PiECMtbh99 = @("?","args","ConsoleFileName","Error","ExecutionContext","false","HOME","Host","input","InputObject","MaximumAliasCount","MaximumDriveCount","MaximumErrorCount","MaximumFunctionCount","MaximumHistoryCount","MaximumVariableCount","MyInvocation","null","PID","PSBoundParameters","PSCommandPath","PSCulture","PSDefaultParameterValues","PSHOME","PSScriptRoot","PSUICulture","PSVersionTable","PWD","ShellId","SynchronizedHash","true")
 
    ForEach($Var in $sWyooBzI99) {
        If($PiECMtbh99 -notcontains $Var.Name) {
        $kAteuUMi99.Variables.Add((New-Object -TypeName System.Management.Automation.Runspaces.SessionStateVariableEntry -ArgumentList $Var.name,$Var.Value,$Var.description,$Var.options,$Var.attributes))
        }
    }
    ForEach($beyMdqbW99 in (Get-ChildItem Function:)) {
        $kAteuUMi99.Commands.Add((New-Object -TypeName System.Management.Automation.Runspaces.SessionStateFunctionEntry -ArgumentList $beyMdqbW99.Name, $beyMdqbW99.Definition))
    }
 
    $jIcfqcgo99 = 0
    $pool = [runspacefactory]::CreateRunspacePool(1, $WOnFtjSs99, $kAteuUMi99, $host)
    $pool.Open()
    $jobs = @()   
    $ps = @()   
    $wait = @()
    $AtsNzEpj99 = $oYkdzXDm99.count
    "`r`n[*] Enumerating $AtsNzEpj99 servers..."
    foreach ($LDWqUnkZ99 in $oYkdzXDm99){
        
        if ($LDWqUnkZ99 -ne ''){
            Write-Verbose "[*] Enumerating server $LDWqUnkZ99 ($jIcfqcgo99 of $($oYkdzXDm99.count))"
            While ($($pool.GetAvailableRunspaces()) -le 0) {
                Start-Sleep -milliseconds 500
            }
    
            $ps += [powershell]::create()
   
            $ps[$jIcfqcgo99].runspacepool = $pool
            [void]$ps[$jIcfqcgo99].AddScript($DQhmJpnN99).AddParameter('Server', $LDWqUnkZ99).AddParameter('Ping', -not $cawYkBUz99).AddParameter('CheckShareAccess', $CTegNIcC99).AddParameter('ExcludedShares', $iTfvSahY99).AddParameter('CheckAdmin', $eXwTPSFH99)
    
            $jobs += $ps[$jIcfqcgo99].BeginInvoke();
     
            $wait += $jobs[$jIcfqcgo99].AsyncWaitHandle
        }
        $jIcfqcgo99 = $jIcfqcgo99 + 1
    }
    Write-Verbose "Waiting for scanning threads to finish..."
    $OUBFowjC99 = Get-Date
    while ($($jobs | ? {$_.IsCompleted -eq $false}).count -gt 0 -or $($($(Get-Date) - $OUBFowjC99).totalSeconds) -gt 60) {
            Start-Sleep -milliseconds 500
        } 
    for ($y = 0; $y -lt $jIcfqcgo99; $y++) {     
        try {   
            $ps[$y].EndInvoke($jobs[$y])   
        } catch {
            Write-Warning "error: $_"  
        }
        finally {
            $ps[$y].Dispose()
        }    
    }
    $pool.Dispose()
}
$Mod = tricycles -ModuleName Win32
$FunctionDefinitions = @(
    (func netapi32 NetShareEnum ([Int]) @([string], [Int], [IntPtr].MakeByRefType(), [Int], [Int32].MakeByRefType(), [Int32].MakeByRefType(), [Int32].MakeByRefType())),
    (func netapi32 NetApiBufferFree ([Int]) @([IntPtr]))
)
$bBDIuNAl99 = wangling $Mod SHARE_INFO_1 @{
    shi1_netname = field 0 String -MarshalAs @('LPWStr')
    shi1_type = field 1 UInt32
    shi1_remark = field 2 String -MarshalAs @('LPWStr')
}
$Types = $FunctionDefinitions | boozers -Module $Mod -Namespace 'Win32'
$AcbFikSY99 = $Types['netapi32']
