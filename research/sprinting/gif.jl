using DelimitedFiles
using CairoMakie

base = "https://raw.githubusercontent.com/tomrottier/SprintingModel/refs/heads/master/Model/7segv2/optimisation"
f1 = "sprinter/10_2_new"
f2 = "college/9_3_new"

datasets = map([f1, f2]) do f
    data1 = readdlm(download(joinpath(base, f, "7segsprint.1")); skipstart = 8)
    data2 = readdlm(download(joinpath(base, f, "7segsprint.11")); skipstart = 8)
    return (data1, data2)
end

fig = Figure()
axs = [Axis(fig[1, i]; autolimitaspect = 1) for i in eachindex(datasets)]
hidedecorations!.(axs)
hidespines!.(axs)

idxs = 1:maximum(d -> size(d[1], 1), datasets)
force_sf = 4.0e-4

record(fig, "combined.mp4", idxs; framerate = 12) do idx
    for (ax, (data1, data2)) in zip(axs, datasets)
        k = min(idx, size(data1, 1))
        empty!(ax)
        xlims!(ax, -0.8, 1.0)
        ylims!(ax, -0.1, 1.7)
        lines!(ax, data1[k, 2:2:16], data1[k, 3:2:17]; color = :black, linewidth = 2)
        lines!(ax, data1[k, [12, 18]], data1[k, [13, 19]]; color = :black, linewidth = 2)
        lines!(ax, data1[k, [4, 8]], data1[k, [5, 9]]; color = :black, linewidth = 2)
        scatter!(ax, data1[k, 26], data1[k, 27]; color = :white, strokewidth = 1)
        lines!(ax, [data2[k, 9], data2[k, 6] * force_sf] .+ data1[k, 4], [0.0, data2[k, 7] * force_sf] .+ data1[k, 5]; color = :red)
    end
end
