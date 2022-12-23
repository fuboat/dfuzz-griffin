select  
  subq_0.c1 as c0, 
  subq_0.c3 as c1, 
  subq_0.c3 as c2, 
  subq_0.c1 as c3, 
  case when ((EXISTS (
          select  
              ref_5.student_id2 as c0, 
              (select ttt from students3)
                 as c1
            from 
              students3 as ref_4
                right join students as ref_5
                on ((ref_4.xxxxxxxx =
-- 1333303590
 subq_0.c0) 
                    and (ref_5.student_id3 is not NULL))
            where (select xxxxxxxx from students3)
                 >=
-- 2057116473
 ref_4.ttt)) 
        or ((1<>1))) 
      and (subq_0.c2 /
-- 441190821
 (select xxxxxxxx from students3)
          ) then subq_0.c0 else subq_0.c0 end
     as c4, 
  subq_0.c1 as c5, 
  nullif(subq_0.c2,
    subq_0.c1) as c6, 
  subq_0.c0 as c7
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_1.student_id2 as c1, 
        ref_3.student_id4 as c2, 
        ref_0.ttt as c3
      from 
        students3 as ref_0
          right join students as ref_1
              right join students3 as ref_2
              on (ref_1.student_id = ref_2.student_id4 )
            right join students3 as ref_3
            on (ref_3.ttt &
-- 1615167308
 null)
          on (ref_0.xxxxxxxx = ref_2.xxxxxxxx )
      where ref_1.student_id is NULL) as subq_0
where ((subq_0.c0 =
-- 1855536242
 VALUES
-- 1928170170
(
        subq_0.c3)) 
    and ((1=1))) 
  or (78 &&
-- 1049783667
 subq_0.c3)