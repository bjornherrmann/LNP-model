function [spikes t] = makeSpikes(dt, mSp, dur)

% [spikes t] = makeSpikes(dt, mSp, dur)
%
% dt  - delta t, referring to the time steps/resolution (should be small, i.e., 0.001)
% mSp - mean spikes per second (e.g., 50), that is firing rate in Hz; use a vector/matrix for more spike trains
% dur - duration of spike train/stimulation
%
% spikes - spike trains [time ndims]
% t - time vector for spikes
%
% Description: The script calculates spike train(s) according to a Poisson process.
%
% ---------
%
%    Copyright (C) 2014, B. Herrmann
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
% -------------------------------------------------------------------------------------------
% B. Herrmann, Email: herrmann.b@gmail.com, 2014-05-25

siz    = size(mSp);                                      % remember size of input
t      = 0:dt:dur;                                       % time vector for spikes
vmSp   = mSp(:)*dt;                                      % column vector for spike rate (per dt)
vmSp   = repmat(vmSp',[length(t) 1]);                % blow up spike rates to matrix
vt     = rand(size(vmSp));                               % random matrix
spikes = vmSp > vt;                                      % spike matrix
spikes = squeeze(reshape(spikes,[length(t) siz]));   % reshape to have orignial dimension

