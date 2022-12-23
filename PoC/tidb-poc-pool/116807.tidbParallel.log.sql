select  
  subq_0.c1 as c0
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1
        from 
          students as ref_0
              right join students as ref_1
              on ((((1=1)) 
                    or ((1<>1))) 
                  and (ref_0.student_id is not NULL))
            inner join students3 as ref_2
            on (ref_2.xxxxxxxx =
-- 570073850
 (select student_id from students)
                  )
        where ref_2.ttt /
-- 1626276121
 ref_2.xxxxxxxx) as subq_0
    left join (select  
          ref_3.student_id as c0, 
          ref_3.student_id3 as c1, 
          ref_3.student_id2 as c2, 
          ref_3.student_id2 as c3, 
          ref_3.student_id2 as c4
        from 
          students as ref_3
        where ref_3.student_id3 is NULL) as subq_1
    on (subq_0.c1 = subq_1.c0 )
where case when nullif(case when (1=1) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        null) &
-- 317097467
 FORMAT
-- 1998562957
(
        BIN
-- 849725352
(
          (select student_id from students)
            ),
        null) then case when SLEEP
-- 1836208501
(
          case when subq_0.c1 LIKE
-- 1329202900
 subq_1.c1 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) %
-- 137806862
 null then mod
-- 1205142902
(
        subq_1.c0,
        subq_1.c3) else mod
-- 1205142902
(
        subq_1.c0,
        subq_1.c3) end
       else case when SLEEP
-- 1836208501
(
          case when subq_0.c1 LIKE
-- 1329202900
 subq_1.c1 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) %
-- 137806862
 null then mod
-- 1205142902
(
        subq_1.c0,
        subq_1.c3) else mod
-- 1205142902
(
        subq_1.c0,
        subq_1.c3) end
       end
     >=
-- 1242608872
 nullif(case when nullif((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) <=
-- 711845894
 null then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ,
    JSON_PRETTY
-- 1026201114
(
      VALUES
-- 1001271361
(
        subq_1.c3)))