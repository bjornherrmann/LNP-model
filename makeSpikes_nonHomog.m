function [spikes] = makeSpikes_nonHomog(dt, iFR)

% [spikes] = makeSpikes_nonHomog(dt, iFR)
%
% dt  - delta t, referring to the time steps or sampling frequency of iFR
%       (but dt - that is binning - should not be too small)
% iFR - vector containing instantaneuos firing rates (or mean firing rate)
%
% spikes - spike train
%
% Description: The script calculates spike train(s) according to a non-homogenous Poisson process.
%
% ---------
%
%    Copyright (C) 2016, B. Herrmann
%    This program is free software: you can redistribute it and/or modify
%    it under the terms of the GNU General Public License as published by
%    the Free Software Foundation, either version 3 of the License, or
%    (at your option) any later version.
%
%    This program is distributed in the hope that it will be useful,
%    but WITHOUT ANY WARRANTY; without even the implied warranty of
%    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
%    GNU General Public License for more details.
%
%    You should have received a copy of the GNU General Public License
%    along with this program.  If not, see <http://www.gnu.org/licenses/>.
%
% -----------------------------------------------------------------------------------------------
% B. Herrmann, Email: herrmann.b@gmail.com, 2016-04-12

spikes = iFR*dt > rand(size(iFR));


