select  
  ref_7.ttt as c0, 
  nullif(ref_7.ttt,
    null) as c1, 
  subq_0.c10 as c2, 
  case when 46 is not NULL then case when subq_0.c8 <=
-- 1977648522
 subq_0.c10 then ref_7.student_id4 else ref_7.student_id4 end
       else case when subq_0.c8 <=
-- 1977648522
 subq_0.c10 then ref_7.student_id4 else ref_7.student_id4 end
       end
     as c3, 
  atan
-- 126610639
(
    subq_0.c0,
    subq_0.c10) as c4
from 
  (select  
          ref_3.student_id4 as c0, 
          ref_4.ttt as c1, 
          ref_3.student_id4 as c2, 
          ref_6.ttt as c3, 
          ref_5.student_id3 as c4, 
          ref_1.student_id2 as c5, 
          (select ttt from students3)
             as c6, 
          ref_3.student_id4 as c7, 
          ref_4.ttt as c8, 
          ref_1.student_id3 as c9, 
          ref_6.xxxxxxxx as c10, 
          ref_5.student_id3 as c11
        from 
          students3 as ref_0
                left join students as ref_1
                  inner join students3 as ref_2
                  on (((1=1)) 
                      or (ref_2.student_id4 <=
-- 1473442062
 (select student_id4 from students3)
                          ))
                on (ref_0.xxxxxxxx <
-- 1450573622
 ref_0.ttt)
              inner join students3 as ref_3
              on ((1<>1))
            inner join students3 as ref_4
                right join students as ref_5
                on (ref_4.student_id4 = ref_5.student_id )
              right join students3 as ref_6
              on (ref_4.ttt &&
-- 959997301
 ref_5.student_id2)
            on (ref_0.ttt ||
-- 76593093
 ref_0.student_id4)
        where (select student_id4 from students3)
             >
-- 105575579
 ref_0.xxxxxxxx) as subq_0
    inner join students3 as ref_7
    on (subq_0.c0 /
-- 2103318776
 VALUES
-- 1777322269
(
          subq_0.c10))
where subq_0.c3 is not NULL