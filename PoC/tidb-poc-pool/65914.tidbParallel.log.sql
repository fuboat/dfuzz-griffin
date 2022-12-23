select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2
from 
  (select  
        LENGTH
-- 463276318
(
          ref_0.ttt) as c0, 
        ref_0.ttt as c1, 
        57 as c2
      from 
        students3 as ref_0
            inner join students3 as ref_1
              left join students as ref_2
              on (ref_1.xxxxxxxx &&
-- 972929446
 ref_1.xxxxxxxx)
            on (ref_0.ttt = ref_1.ttt )
          inner join students as ref_3
          on (ref_0.xxxxxxxx is NULL)
      where ref_1.xxxxxxxx %
-- 360140678
 (select ttt from students3)
          ) as subq_0
where subq_0.c1 <=
-- 1700684580
 case when subq_0.c2 !=
-- 1261817689
 VALUES
-- 1168109159
(
        subq_0.c1) then subq_0.c2 else subq_0.c2 end
    