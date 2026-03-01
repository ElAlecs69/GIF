clc;
clear;
close all;

% Cargar la imagen
imagen = imread('paisaje.jpg'); % Asegúrate de tener la imagen en tu carpeta de trabajo
imagen = imresize(imagen, [256, 256]); % Redimensionar si es necesario

% Número de frames en la animación
numFrames = 200;  % Aumento de frames para mayor duración

% Crear una figura para mostrar la animación
figure;

% Definir el archivo GIF de salida
outputGif = 'animacion_rotacion_larga_con_escala.gif';

% Bucle para generar la animación
for k = 1:numFrames
    % Factor de aceleración para control de movimiento gradual
    factorMovimiento = (k / numFrames)^2; % Movimiento más lento al principio y más rápido al final
    
    % Desplazamiento en X e Y (traslación)
    traslacionX = 20 * factorMovimiento * sin(k * 2 * pi / numFrames); % Movimiento cíclico
    traslacionY = 20 * factorMovimiento * cos(k * 2 * pi / numFrames); % Movimiento cíclico
    
    % Aumento del ángulo de rotación (giro más pronunciado)
    angulo = 45 * factorMovimiento * sin(k * 4 * pi / numFrames); % Aumento del ángulo en cada frame
    
    % Escala de la imagen (hace que la imagen cambie de tamaño)
    escala = 1 + 0.5 * factorMovimiento * sin(k * 2 * pi / numFrames); % Aumenta el tamaño al final

    % Aplicar la transformación geométrica (traslación, rotación y escala)
    tform = affine2d([escala * cosd(angulo), -escala * sind(angulo), 0; 
                      escala * sind(angulo), escala * cosd(angulo), 0; 
                      traslacionX, traslacionY, 1]);
    imagenTransformada = imwarp(imagen, tform, 'OutputView', imref2d(size(imagen)));

    % Mostrar la imagen transformada
    imshow(imagenTransformada);
    axis off;
    drawnow;
    
    % Guardar el frame en un GIF con mayor duración (se ajusta DelayTime)
    [A, map] = rgb2ind(imagenTransformada, 256); % Convertir a índice de color
    if k == 1
        imwrite(A, map, outputGif, 'gif', 'Loopcount', inf, 'DelayTime', 0.1); % Crear el GIF con un delay mayor
    else
        imwrite(A, map, outputGif, 'gif', 'WriteMode', 'append', 'DelayTime', 0.1); % Agregar los frames con delay
    end
end

