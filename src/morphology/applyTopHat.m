
function [imagemCorrigida, imagemTopHat] = applyTopHat(imagemOriginal, SE, raio)
% APPLYTOPHAT Aplica o Black Top-hat em uma imagem para correção de iluminação.
%
% Etapas:
% 1. Configuração dos parâmetros.
% 2. Conversão da imagem para escala de cinza.
% 3. Definição do elemento estruturante.
% 4. Aplicação do Black Top-hat (fechamento - imagem).
% 5. Preparação da imagem para OCR.
%
% Entradas:
% imagemOriginal - Imagem de entrada.
% raio - Parâmetro utilizado para calcular o tamanho do elemento estruturante.
%
% Saídas:
% imagemCorrigida - Imagem preparada para o OCR.
% imagemTopHat - Resultado da transformação Black Top-hat.


%% 1. Configuração dos parâmetros

% Verifica se o parâmetro é um número inteiro positivo.
validateattributes(raio, {'numeric'}, ...
    {'scalar', 'integer', 'positive'});


%% 2. Conversão da imagem para escala de cinza

% Converte imagens RGB para escala de cinza.
if size(imagemOriginal, 3) == 3
    imagemCinza = rgb2gray(imagemOriginal);
else
    imagemCinza = imagemOriginal;
end

%% 3. Definição do elemento estruturante

% Calcula o tamanho com base no raio
tamanho = 2 * raio + 1;

if strcmp(SE, 'square')
    % Elemento estruturante quadrado
    elementoEstruturante = strel('square', tamanho);

elseif strcmp(SE, 'rectangle')
    % Elemento estruturante retangular
    alturaRetangulo = tamanho;
    larguraRetangulo = round(tamanho * 1.5);

    elementoEstruturante = strel('rectangle', ...
        [alturaRetangulo, larguraRetangulo]);

else
    elementoEstruturante = strel(SE, raio);
end


%% 4. Aplicação do Black Top-hat

imagemFechamento = imclose( ...
    imagemCinza, elementoEstruturante);


imagemTopHat = imsubtract( ...
    imagemFechamento, imagemCinza);


%% 5. Preparação da imagem para OCR

imagemCorrigida = imcomplement(imagemTopHat);

end
