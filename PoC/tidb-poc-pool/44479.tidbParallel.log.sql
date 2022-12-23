select  
  case when (1<>1) then subq_0.c0 else subq_0.c0 end
     as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_3.student_id as c0
      from 
        students3 as ref_0
          left join students as ref_1
              inner join students as ref_2
                left join students as ref_3
                on (((1=1)) 
                    or (ref_2.student_id2 OR
-- 1255277889
 null))
              on (ref_1.student_id2 = ref_2.student_id )
            left join students as ref_4
            on ((1<>1))
          on ((ref_0.ttt XOR
-- 1900683565
 (select xxxxxxxx from students3)
                  ) 
              and (ref_2.student_id3 AND
-- 960014843
 ref_0.xxxxxxxx))
      where ref_4.student_id is NULL) as subq_0
where nullif(VALUES
-- 670759813
(
      subq_0.c0),
    case when subq_0.c0 ||
-- 2038366418
 subq_0.c0 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ) LIKE
-- 711143892
 case when case when (select ttt from students3)
             |
-- 1477207840
 null then (select ttt from students3)
           else (select ttt from students3)
           end
         !=
-- 1839702201
 (select ttt from students3)
         then null else null end
    