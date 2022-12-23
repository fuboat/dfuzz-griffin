select  
  ref_0.student_id as c0, 
  ref_0.student_id2 as c1
from 
  students as ref_0
where EXISTS (
  select  
      ref_3.ttt as c0, 
      ref_1.student_id as c1, 
      ref_5.ttt as c2, 
      ref_0.student_id3 as c3, 
      ref_5.student_id4 as c4, 
      (select student_id4 from students3)
         as c5, 
      case when ref_5.ttt >=
-- 716909182
 (select xxxxxxxx from students3)
             then ref_6.student_id4 else ref_6.student_id4 end
         as c6, 
      ref_6.xxxxxxxx as c7, 
      ref_3.xxxxxxxx as c8, 
      ref_3.ttt as c9, 
      ref_4.student_id as c10, 
      ref_4.student_id as c11, 
      ref_0.student_id as c12, 
      ref_6.student_id4 as c13, 
      ref_4.student_id2 as c14, 
      nullif(ref_1.student_id,
        ref_1.student_id3) as c15, 
      ref_6.student_id4 as c16, 
      (select ttt from students3)
         as c17, 
      ref_3.ttt as c18
    from 
      students as ref_1
          right join students3 as ref_2
            inner join students3 as ref_3
              left join students as ref_4
                inner join students3 as ref_5
                on (ref_5.ttt LIKE
-- 902814195
 ref_5.ttt)
              on (ref_3.xxxxxxxx = ref_5.xxxxxxxx )
            on (ref_2.xxxxxxxx =
-- 432693178
 ref_3.ttt)
          on ((ref_0.student_id3 ||
-- 1857718659
 ref_3.ttt) 
              and (ref_2.xxxxxxxx OR
-- 254712913
 (select xxxxxxxx from students3)
                  ))
        right join students3 as ref_6
        on (((1=1)) 
            and (ref_5.student_id4 is NULL))
    where VALUES
-- 705884929
(
        ref_5.xxxxxxxx) MOD
-- 718004486
 ref_6.ttt)