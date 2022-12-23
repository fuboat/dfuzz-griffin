select  
  case when subq_0.c5 %
-- 1481163338
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
     as c0
from 
  (select  
        43 as c0, 
        ref_2.student_id4 as c1, 
        ref_1.student_id2 as c2, 
        case when ref_2.xxxxxxxx XOR
-- 1287087586
 ref_4.xxxxxxxx then ref_0.student_id else ref_0.student_id end
           as c3, 
        ref_4.xxxxxxxx as c4, 
        ref_4.xxxxxxxx as c5, 
        ref_1.student_id2 as c6, 
        ref_4.ttt as c7, 
        ref_1.student_id3 as c8, 
        ref_2.ttt as c9, 
        ref_1.student_id3 as c10
      from 
        students as ref_0
          inner join students as ref_1
              left join students3 as ref_2
              on ((1<>1))
            right join students as ref_3
              left join students3 as ref_4
              on (ref_3.student_id2 = ref_4.student_id4 )
            on (ref_2.student_id4 = ref_3.student_id )
          on (ref_0.student_id2 = ref_2.student_id4 )
      where ref_2.xxxxxxxx *
-- 65767522
 ref_3.student_id2) as subq_0
where subq_0.c4 |
-- 1670325922
 case when subq_0.c8 <=
-- 1538044131
 subq_0.c9 then VALUES
-- 1741152161
(
      subq_0.c2) else VALUES
-- 1741152161
(
      subq_0.c2) end
    