select  
  ref_3.student_id4 as c0, 
  subq_0.c1 as c1, 
  case when ref_3.xxxxxxxx MOD
-- 1055096860
 ref_4.student_id4 then (select student_id4 from students3)
       else (select student_id4 from students3)
       end
     as c2
from 
  students as ref_0
    left join (select  
              ref_1.student_id4 as c0, 
              ref_1.student_id4 as c1, 
              ref_1.student_id4 as c2, 
              ref_1.student_id4 as c3, 
              (select ttt from students3)
                 as c4, 
              ref_1.student_id4 as c5, 
              ref_1.ttt as c6
            from 
              students3 as ref_1
            where ref_1.xxxxxxxx is NULL) as subq_0
        inner join students as ref_2
        on (subq_0.c3 = ref_2.student_id )
      inner join students3 as ref_3
        inner join students3 as ref_4
        on (ref_3.ttt = ref_4.ttt )
      on (EXISTS (
          select  
              ref_3.xxxxxxxx as c0
            from 
              students3 as ref_5
            where subq_0.c2 is NULL))
    on (ref_4.xxxxxxxx <
-- 1311867490
 ref_3.xxxxxxxx)
where VALUES
-- 503644409
(
    subq_0.c5) <=
-- 1245041636
 ref_3.xxxxxxxx