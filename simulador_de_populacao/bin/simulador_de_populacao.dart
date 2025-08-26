void main(){
  int mes;
  int adultos=2;
  int jovens=2;
  int populacaodecoelhos=0;
  //Primeiros 12 meses
  for(mes=1; mes<=12; mes++){
      populacaodecoelhos=adultos+jovens;

      print('Mês: $mes, Populacao de coelhos: $populacaodecoelhos , adultos: $adultos, jovens: $jovens');

      int novoJovens= adultos*2;//cada adulto gera 2 jovens
      adultos+=jovens;          //jovens do mês passado viram adultos
      jovens=novoJovens;        //novos jovens são gerados
  }

  print('\n--- Predador introduzido apos o mes 12---\n');

  //meses seguintes com predação de 75%
  for(mes=1;mes<=12; mes++){
      populacaodecoelhos=adultos+jovens;
      print('Mês: $mes, Populacao de coelhos: $populacaodecoelhos , adultos: $adultos, jovens: $jovens');

      //reduz 75% da população total
      int novototal = (populacaodecoelhos * 0.25).round();
      
      if(populacaodecoelhos==0){
        adultos =0;
        jovens=0;
      }else{
        //mantem a proporção entre jovens e adultos
        int novosAdultos=(novototal*(adultos/populacaodecoelhos)).round();
        int novosJovens=novototal-novosAdultos;

        adultos=novosAdultos;
        jovens= novosJovens;
      }
  }
  
}