select  
  ref_0.student_id3 as c0, 
  ref_0.student_id as c1, 
  (select student_id from students)
     as c2, 
  ref_0.student_id as c3, 
  subq_0.c0 as c4, 
  ref_0.student_id3 as c5, 
  ref_0.student_id2 as c6, 
  subq_0.c0 as c7
from 
  students as ref_0
    right join (select  
          ref_1.student_id3 as c0
        from 
          students as ref_1
              left join students3 as ref_2
              on (ref_1.student_id2 = ref_2.student_id4 )
            inner join students as ref_3
              inner join students3 as ref_4
              on (ref_4.ttt MOD
-- 746263266
 ref_3.student_id)
            on (ref_1.student_id3 = ref_3.student_id )
        where ref_2.ttt is NULL) as subq_0
    on (coalesce((select student_id from students)
            ,
          42) %
-- 1261817689
 case when ref_0.student_id3 is not NULL then JSON_REMOVE
-- 1879222665
(
            null,
            subq_0.c0) else JSON_REMOVE
-- 1879222665
(
            null,
            subq_0.c0) end
          )
where case when case when case when ((1=1)) 
              or (ref_0.student_id LIKE
-- 875204209
 ref_0.student_id3) then (select ttt from students3)
               else (select ttt from students3)
               end
             =
-- 1721446521
 (select xxxxxxxx from students3)
             then VALUES
-- 1368887374
(
          ref_0.student_id2) else VALUES
-- 1368887374
(
          ref_0.student_id2) end
         =
-- 1721446521
 (select xxxxxxxx from students3)
         then null else null end
     *
-- 670313062
 coalesce(case when case when ref_0.student_id is NULL then (select ttt from students3)
             else (select ttt from students3)
             end
           /
-- 1196986752
 null then case when ref_0.student_id2 is NULL then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when ref_0.student_id2 is NULL then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
      ,
    case when ref_0.student_id3 is NULL then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      )