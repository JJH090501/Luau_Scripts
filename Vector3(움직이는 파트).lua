local part = script.Parent

local rotateSpeed = 1

while true do

	local a = true
	local b = true

	local a1 = 0
	local b1 = 0

	while a do
		part.Position += Vector3.new(0.1,0,0)
		part.Orientation += Vector3.new(0, rotateSpeed, 0) -- 반대 방향으로 X축 회전
		a1 += 1
		wait(0.03) -- 딜레이 추가
		if a1 > 100 then
			a = false
		end
	end
	while b do
		part.Position -= Vector3.new(0.1,0,0)
		part.Orientation -= Vector3.new(0, rotateSpeed, 0) -- 반대 방향으로 X축 회전
		b1 += 1
		wait(0.03) -- 딜레이 추가
		if b1 > 100 then
			b = false
		end
	end
end