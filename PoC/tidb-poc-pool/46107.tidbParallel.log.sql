select  
  subq_1.c1 as c0, 
  subq_1.c2 as c1, 
  subq_0.c10 as c2
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.student_id4 as c1, 
          ref_0.student_id4 as c2, 
          ref_0.ttt as c3, 
          ref_0.xxxxxxxx as c4, 
          ref_0.xxxxxxxx as c5, 
          ref_0.xxxxxxxx as c6, 
          ref_0.student_id4 as c7, 
          ref_0.ttt as c8, 
          7 as c9, 
          ref_0.ttt as c10, 
          ref_0.student_id4 as c11, 
          ref_0.xxxxxxxx as c12
        from 
          students3 as ref_0
        where ref_0.ttt >
-- 524688209
 ref_0.student_id4) as subq_0
    right join (select  
          ref_5.ttt as c0, 
          (select ttt from students3)
             as c1, 
          ref_5.student_id4 as c2, 
          ref_4.student_id3 as c3, 
          ref_1.student_id4 as c4
        from 
          students3 as ref_1
              right join students as ref_2
              on (ref_2.student_id3 is NULL)
            left join students3 as ref_3
              right join students as ref_4
                inner join students3 as ref_5
                on (ref_5.ttt LIKE
-- 1328104339
 ref_5.ttt)
              on ((1<>1))
            on (ref_2.student_id = ref_4.student_id )
        where EXISTS (
          select  
              ref_1.ttt as c0, 
              ref_6.student_id3 as c1, 
              ref_2.student_id3 as c2, 
              4 as c3, 
              ref_7.student_id2 as c4
            from 
              students as ref_6
                left join students as ref_7
                on (ref_6.student_id = ref_7.student_id )
            where (1<>1))) as subq_1
    on (subq_1.c4 is NULL)
where VALUES
-- 146266066
(
    subq_0.c12) MOD
-- 1411328205
 case when subq_0.c8 !=
-- 1957747793
 subq_1.c4 then subq_0.c11 else subq_0.c11 end
    