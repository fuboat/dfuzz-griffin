select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  ref_0.student_id as c3, 
  case when (case when ((select xxxxxxxx from students3)
                 >=
-- 1750003033
 null) 
            or (ref_3.ttt OR
-- 1505193512
 ref_3.xxxxxxxx) then subq_1.c0 else subq_1.c0 end
           >=
-- 1781999754
 ref_3.xxxxxxxx) 
      and (((ref_3.xxxxxxxx =
-- 570073850
 ref_0.student_id) 
          or (EXISTS (
            select  
                ref_0.student_id3 as c0
              from 
                students3 as ref_8
              where (ref_3.xxxxxxxx is not NULL) 
                or ((select student_id4 from students3)
                     LIKE
-- 1503885238
 ref_4.student_id3)))) 
        and (ref_3.student_id4 /
-- 1789366143
 ref_2.student_id3)) then ref_2.student_id2 else ref_2.student_id2 end
     as c4, 
  subq_1.c0 as c5, 
  ref_2.student_id2 as c6, 
  ref_3.student_id4 as c7
from 
  students as ref_0
        right join (select  
              ref_1.student_id3 as c0
            from 
              students as ref_1
            where (ref_1.student_id XOR
-- 716334471
 (select ttt from students3)
                  ) 
              or (null =
-- 195740084
 null)) as subq_0
        on (66 ^
-- 126401947
 null)
      inner join students as ref_2
          left join students3 as ref_3
            left join students as ref_4
            on (ref_3.xxxxxxxx =
-- 337739299
 ref_3.xxxxxxxx)
          on (ref_3.xxxxxxxx /
-- 1909002904
 ref_2.student_id2)
        left join students as ref_5
        on ((ref_2.student_id <=
-- 776532036
 ref_3.xxxxxxxx) 
            and (ref_3.ttt %
-- 1059961393
 ref_3.ttt))
      on (ref_3.ttt >=
-- 114723506
 ref_3.ttt)
    left join (select  
          ref_6.student_id4 as c0
        from 
          students3 as ref_6
            inner join students3 as ref_7
            on (ref_6.xxxxxxxx OR
-- 37487770
 ref_7.ttt)
        where (1=1)) as subq_1
    on (21 is NULL)
where VALUES
-- 1942739003
(
    ref_0.student_id2) <=
-- 1346811305
 subq_1.c0