select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2
from 
  (select  
        ref_3.student_id as c0, 
        CEILING
-- 135054024
(
          ref_7.student_id4) as c1, 
        coalesce(ref_7.student_id4,
          ref_3.student_id2) as c2
      from 
        students3 as ref_0
            right join students as ref_1
                  left join students as ref_2
                  on ((1=1))
                left join students as ref_3
                  right join students as ref_4
                  on ((select ttt from students3)
                         >=
-- 1832237385
 (select ttt from students3)
                        )
                on (((select ttt from students3)
                         LIKE
-- 1065261921
 null) 
                    and (EXISTS (
                      select  
                          ref_2.student_id3 as c0
                        from 
                          students3 as ref_5
                        where ref_5.xxxxxxxx |
-- 2144072703
 ref_5.xxxxxxxx)))
              inner join students3 as ref_6
              on (ref_6.ttt |
-- 2137798942
 ref_1.student_id3)
            on (ref_6.xxxxxxxx <>
-- 976112927
 ref_2.student_id2)
          right join students3 as ref_7
          on ((ref_6.ttt ||
-- 1660641217
 ref_0.ttt) 
              and (ref_6.xxxxxxxx ^
-- 1571667694
 ref_4.student_id2))
      where ref_7.ttt /
-- 1972451449
 ref_4.student_id3) as subq_0
where subq_0.c2 !=
-- 1180889079
 VALUES
-- 456926754
(
    subq_0.c0)