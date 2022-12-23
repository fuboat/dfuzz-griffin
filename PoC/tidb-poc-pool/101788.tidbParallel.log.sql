select  
  subq_0.c4 as c0, 
  subq_0.c2 as c1, 
  26 as c2, 
  subq_0.c1 as c3, 
  case when subq_0.c2 AND
-- 1152247220
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
     as c4, 
  subq_0.c4 as c5, 
  subq_0.c4 as c6
from 
  (select  
        ref_4.student_id4 as c0, 
        ref_0.student_id2 as c1, 
        ref_4.xxxxxxxx as c2, 
        ref_3.student_id4 as c3, 
        ref_6.student_id as c4
      from 
        students as ref_0
                  left join students3 as ref_1
                  on ((1<>1))
                left join students3 as ref_2
                on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
              inner join students3 as ref_3
              on (ref_2.xxxxxxxx is not NULL)
            left join students3 as ref_4
            on (ref_2.student_id4 = ref_4.student_id4 )
          right join students as ref_5
            inner join students as ref_6
            on (ref_5.student_id = ref_6.student_id )
          on (ref_2.student_id4 = ref_6.student_id )
      where ref_1.xxxxxxxx %
-- 1208622409
 case when (select ttt from students3)
               !=
-- 1006263012
 ref_4.ttt then ref_2.student_id4 else ref_2.student_id4 end
          ) as subq_0
where (subq_0.c0 /
-- 1985008568
 VALUES
-- 1430378385
(
      subq_0.c1)) 
  and ((subq_0.c1 >
-- 883843424
 subq_0.c2) 
    or (subq_0.c4 >=
-- 249814746
 coalesce(coalesce(null,
          case when subq_0.c1 LIKE
-- 1227977990
 subq_0.c2 then (select ttt from students3)
               else (select ttt from students3)
               end
            ),
        null)))