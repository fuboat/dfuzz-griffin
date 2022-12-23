select  
  ref_6.ttt as c0
from 
  (select  
          nullif(ref_0.student_id4,
            ref_3.student_id) as c0, 
          89 as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_1.student_id as c3, 
          ref_1.student_id3 as c4
        from 
          students3 as ref_0
              left join students as ref_1
                left join students3 as ref_2
                on (ref_2.xxxxxxxx MOD
-- 799838280
 ref_2.ttt)
              on (ref_0.ttt &
-- 204439060
 ref_0.student_id4)
            inner join students as ref_3
              inner join students3 as ref_4
              on (ref_4.ttt *
-- 1470490118
 ref_3.student_id2)
            on (EXISTS (
                select  
                    ref_4.ttt as c0
                  from 
                    students as ref_5
                  where ref_3.student_id is not NULL))
        where ((select ttt from students3)
               &
-- 204439060
 ref_3.student_id3) 
          or (ref_2.xxxxxxxx |
-- 1670325922
 ref_4.ttt)) as subq_0
    left join students3 as ref_6
      inner join students as ref_7
        inner join students as ref_8
        on (((1<>1)) 
            or (ref_7.student_id is NULL))
      on (ref_6.student_id4 = ref_7.student_id )
    on (subq_0.c4 is not NULL)
where coalesce(VALUES
-- 546299808
(
      ref_8.student_id3),
    ref_6.xxxxxxxx) OR
-- 1223650303
 subq_0.c2