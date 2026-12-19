call AddFiles %0 :[StateRepository_Files]

set _SRD_Files=srd.7z
if %VER[3]% GEQ 22631 (
  call RegCopyEx Services "StateRepository"
  mkdir "%X%\ProgramData\Microsoft\Windows\AppRepository\"
  set _SRD_Files=srd_22631.7z
)

if %VER[3]% GEQ 26100 (
  if %VER[4]% GEQ 8457 (
    set _SRD_Files=srd_26300.7z
  )
)

if %VER[3]% GEQ 27842 (
  set _SRD_Files=srd_27842.7z
)

if %VER[3]% GEQ 28000 (
  if %VER[4]% GEQ 1890 (
    set _SRD_Files=srd_26300.7z
  )
)

if %VER[3]% GEQ 26100 (
  if %VER[4]% GEQ 10251 (
    set _SRD_Files=srd_26x00.10251.7z
  )
)

if %VER[3]% GEQ 29728 (
  if %VER[4]% GEQ 1002 (
    set _SRD_Files=srd_29728.1002.7z
  )
)

if exist %_SRD_Files% (
  call Extract2X %_SRD_Files% "%X%\ProgramData\Microsoft\Windows\AppRepository\"
)
set _SRD_Files=
goto :EOF


:[StateRepository_Files]
@\Windows\System32\
StateRepository.core.dll
Windows.StateRepository.dll
Windows.StateRepositoryBroker.dll
Windows.StateRepositoryCore.dll
Windows.StateRepositoryClient.dll
Windows.StateRepositoryPS.dll
Windows.StateRepositoryUpgrade.dll
goto :EOF