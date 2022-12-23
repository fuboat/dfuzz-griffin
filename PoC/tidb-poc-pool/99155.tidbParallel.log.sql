select  
  subq_1.c17 as c0, 
  subq_1.c9 as c1, 
  subq_1.c20 as c2
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id2 as c1, 
          ref_1.student_id as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id as c4
        from 
          students as ref_0
            inner join students as ref_1
            on (null LIKE
-- 1433102829
 (select xxxxxxxx from students3)
                  )
        where (select ttt from students3)
             ||
-- 1617876982
 null) as subq_0
    left join (select distinct 
          ref_2.student_id3 as c0, 
          ref_2.student_id2 as c1, 
          ref_2.student_id3 as c2, 
          ref_2.student_id2 as c3, 
          ref_2.student_id as c4, 
          ref_2.student_id3 as c5, 
          ref_2.student_id2 as c6, 
          ref_2.student_id3 as c7, 
          IS_UUID
-- 327305250
(
            (select xxxxxxxx from students3)
              ) as c8, 
          (select xxxxxxxx from students3)
             as c9, 
          ref_2.student_id2 as c10, 
          ref_2.student_id as c11, 
          ref_2.student_id as c12, 
          ref_2.student_id3 as c13, 
          ref_2.student_id as c14, 
          ref_2.student_id2 as c15, 
          ref_2.student_id as c16, 
          ref_2.student_id3 as c17, 
          23 as c18, 
          ref_2.student_id2 as c19, 
          ref_2.student_id2 as c20
        from 
          students as ref_2
        where nullif((select xxxxxxxx from students3)
              ,
            (select xxxxxxxx from students3)
              ) <>
-- 1469262009
 (select xxxxxxxx from students3)
            ) as subq_1
    on (subq_0.c2 = subq_1.c0 )
where (case when case when EXISTS (
            select  
                subq_1.c10 as c0, 
                ref_3.ttt as c1, 
                subq_0.c4 as c2
              from 
                students3 as ref_3
              where subq_1.c7 is NULL) then (select ttt from students3)
             else (select ttt from students3)
             end
           ||
-- 409544918
 (select student_id4 from students3)
           then subq_1.c10 else subq_1.c10 end
       is NULL) 
  and (case when (1=1) then (select ttt from students3)
         else (select ttt from students3)
         end
       =
-- 1057467587
 JSON_QUOTE
-- 900874211
(
      case when subq_1.c9 *
-- 1911165193
 (select ttt from students3)
             then subq_1.c9 else subq_1.c9 end
        ))