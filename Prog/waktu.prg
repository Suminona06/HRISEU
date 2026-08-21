&& hitung waktu
Function tWaktu( tnElapsedSeconds )
  Local loObject

  loObject = Createobject( 'Line' )
  With loObject
    .AddProperty( 'nDays', Int( tnElapsedSeconds / 86400 ) )
    .AddProperty( 'nHours', Int(( tnElapsedSeconds % 86400 ) / 3600 ) )
    .AddProperty( 'nMins', Int(( tnElapsedSeconds % 3600 ) / 60 ) )
    .AddProperty( 'nSecs', Int( tnElapsedSeconds % 60 ) )
  Endwith

  Return loObject
Endfunc