select  
  15 as c0, 
  greatest
-- 1476055251
(
    LOCATE
-- 1569688345
(
      (select ttt from students3)
        ,
      subq_0.c3),
    subq_0.c0) as c1, 
  JSON_STORAGE_SIZE
-- 1241289308
(
    subq_0.c3) as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4
from 
  (select  
        ref_4.student_id as c0, 
        ref_0.student_id as c1, 
        ref_1.student_id3 as c2, 
        ref_1.student_id3 as c3
      from 
        students as ref_0
              left join students as ref_1
                left join students as ref_2
                on (ref_2.student_id >
-- 621795933
 ref_1.student_id3)
              on (((((select xxxxxxxx from students3)
                           <
-- 256004034
 (select xxxxxxxx from students3)
                          ) 
                      and (ref_0.student_id3 is not NULL)) 
                    or (((select xxxxxxxx from students3)
                           =
-- 762304962
 null) 
                      and (ref_0.student_id2 is not NULL))) 
                  and ((null LIKE
-- 961820431
 null) 
                    or (ref_1.student_id2 is NULL)))
            left join students3 as ref_3
            on ((1=1))
          inner join students as ref_4
          on (ref_4.student_id2 is not NULL)
      where (EXISTS (
          select  
              ref_1.student_id as c0, 
              ref_1.student_id2 as c1, 
              ref_1.student_id3 as c2, 
              ref_1.student_id3 as c3, 
              ref_5.student_id4 as c4, 
              ref_5.student_id4 as c5
            from 
              students3 as ref_5
            where ref_3.xxxxxxxx is NULL)) 
        or (null MOD
-- 591209039
 ref_4.student_id2)) as subq_0
where null |
-- 1622453485
 coalesce(null,
    nullif(VALUES
-- 1962847194
(
        subq_0.c2),
      nullif((select ttt from students3)
          ,
        case when subq_0.c1 <
-- 1600371097
 (select ttt from students3)
               then coalesce(null,
            (select ttt from students3)
              ) else coalesce(null,
            (select ttt from students3)
              ) end
          )))