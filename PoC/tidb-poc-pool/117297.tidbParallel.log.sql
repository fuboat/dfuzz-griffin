select  
  subq_0.c4 as c0
from 
  students as ref_0
      inner join (select  
              ref_1.student_id4 as c0, 
              ref_1.ttt as c1, 
              ref_1.xxxxxxxx as c2, 
              ref_1.student_id4 as c3, 
              ref_1.ttt as c4
            from 
              students3 as ref_1
            where ref_1.xxxxxxxx %
-- 258493785
 ref_1.ttt) as subq_0
        right join students3 as ref_2
        on (subq_0.c1 = ref_2.ttt )
      on (subq_0.c3 >
-- 78804478
 ref_0.student_id2)
    right join students as ref_3
    on (((((subq_0.c4 <>
-- 727393098
 subq_0.c2) 
              or (ref_2.xxxxxxxx is not NULL)) 
            and (subq_0.c0 &&
-- 1860923474
 ref_3.student_id3)) 
          or (ref_0.student_id2 is NULL)) 
        or (((ref_2.xxxxxxxx ||
-- 718560540
 ref_3.student_id) 
            and ((1=1))) 
          and (ref_2.ttt >=
-- 1654017501
 subq_0.c0)))
where subq_0.c4 ||
-- 1142577956
 JSON_UNQUOTE
-- 54080843
(
    case when ((1<>1)) 
        and (subq_0.c1 is not NULL) then subq_0.c2 else subq_0.c2 end
      )