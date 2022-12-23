select  
  ref_1.xxxxxxxx as c0
from 
  (select  
            65 as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id2 as c2
          from 
            students as ref_0
          where ref_0.student_id2 is NULL) as subq_0
      inner join students3 as ref_1
            inner join students3 as ref_2
            on ((1=1))
          left join students as ref_3
          on (ref_2.ttt is NULL)
        right join students3 as ref_4
        on (ref_4.xxxxxxxx ^
-- 1047372231
 null)
      on (ref_4.xxxxxxxx *
-- 2142757034
 (select ttt from students3)
            )
    inner join (select  
          ref_7.student_id2 as c0, 
          ref_5.student_id4 as c1, 
          ref_5.student_id4 as c2
        from 
          students3 as ref_5
              left join students as ref_6
                inner join students as ref_7
                on ((ref_7.student_id3 is NULL) 
                    or ((select ttt from students3)
                         %
-- 1131176229
 ref_7.student_id))
              on (ref_5.student_id4 = ref_6.student_id )
            inner join students as ref_8
            on (ref_5.student_id4 = ref_8.student_id )
        where ref_7.student_id &&
-- 2114738097
 ref_8.student_id) as subq_1
    on (subq_0.c2 = subq_1.c0 )
where nullif(ref_1.ttt,
    VALUES
-- 962564682
(
      ref_1.xxxxxxxx)) AND
-- 1344247686
 ref_4.ttt