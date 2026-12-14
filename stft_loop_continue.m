sample = audioread("ka.wav");
length = size(sample);
length = length(1);

cell_size = 1000;
cell_count = 2*ceil(length/cell_size);


% this returns an array of windowed outputs of the FFT.
cells = takestft(sample, cell_size);

cell_to_loop = cells(:, round(cell_count/2));
cells_to_inject = zeros(cell_size, 10);
for s = 1:10
    cells_to_inject(:, s) = cell_to_loop;
end

new_cells = zeros(cell_size, cell_count+10);
new_cells(:, round(cell_count/2)) = cells(:, round(cell_count/2));
new_cells(:, round(cell_count/2):round(cell_count/2)+9) = cells_to_inject;
new_cells(:, round(cell_count/2)+11 : cell_count+10) = cells(:, round(cell_count/2)+1:cell_count);


% this returns the fully real output for the ISTFT.
output = invertstft(new_cells);

audiowrite("output_extension.wav", output, 44100);



