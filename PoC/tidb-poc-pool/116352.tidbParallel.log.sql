select  
  case when (select xxxxxxxx from students3)
         ^
-- 629037203
 (select ttt from students3)
         then subq_1.c1 else subq_1.c1 end
     as c0, 
  subq_1.c5 as c1, 
  subq_1.c5 as c2, 
  subq_1.c5 as c3, 
  subq_1.c0 as c4, 
  subq_1.c4 as c5, 
  subq_1.c1 as c6, 
  subq_1.c2 as c7, 
  subq_1.c3 as c8, 
  subq_1.c4 as c9, 
  subq_1.c5 as c10, 
  subq_1.c0 as c11, 
  subq_1.c3 as c12, 
  subq_1.c1 as c13, 
  subq_1.c2 as c14, 
  LTRIM
-- 547673683
(
    nullif(BIN_TO_UUID
-- 1983215566
(
        nullif(null,
          (select ttt from students3)
            ),
        coalesce((select ttt from students3)
            ,
          coalesce((select ttt from students3)
              ,
            null))),
      case when subq_1.c0 <>
-- 2094902511
 subq_1.c1 then nullif(nullif((select ttt from students3)
              ,
            (select ttt from students3)
              ),
          (select ttt from students3)
            ) else nullif(nullif((select ttt from students3)
              ,
            (select ttt from students3)
              ),
          (select ttt from students3)
            ) end
        )) as c15
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_1.xxxxxxxx as c1, 
        subq_0.c7 as c2, 
        ref_1.student_id4 as c3, 
        ref_0.student_id3 as c4, 
        subq_0.c2 as c5
      from 
        students as ref_0
            left join students3 as ref_1
            on (ref_0.student_id3 = ref_1.student_id4 )
          left join (select  
                ref_2.student_id3 as c0, 
                ref_2.student_id as c1, 
                ref_2.student_id3 as c2, 
                (select student_id from students)
                   as c3, 
                ref_2.student_id2 as c4, 
                ref_2.student_id3 as c5, 
                ref_2.student_id3 as c6, 
                ref_2.student_id3 as c7, 
                ref_2.student_id3 as c8
              from 
                students as ref_2
              where (ref_2.student_id2 !=
-- 1923038562
 ref_2.student_id2) 
                or (((EXISTS (
                      select  
                          ref_3.ttt as c0, 
                          ref_2.student_id as c1
                        from 
                          students3 as ref_3
                        where ref_3.ttt <=
-- 157105860
 ref_2.student_id2)) 
                    and ((ref_2.student_id is not NULL) 
                      and ((1=1)))) 
                  and ((select ttt from students3)
                       AND
-- 1374193635
 null))) as subq_0
          on (ref_1.ttt *
-- 1297089074
 ref_1.ttt)
      where (ref_0.student_id >
-- 2118727711
 ref_1.ttt) 
        and (ref_1.xxxxxxxx ^
-- 629037203
 ref_1.ttt)) as subq_1
where case when (subq_1.c2 MOD
-- 1179581615
 subq_1.c0) 
      or (subq_1.c2 is not NULL) then UUID_TO_BIN
-- 1398496345
(
      coalesce((select ttt from students3)
          ,
        (select ttt from students3)
          ),
      case when subq_1.c1 >
-- 392816597
 coalesce(subq_1.c1,
            subq_1.c1) then VALUES
-- 382030049
(
          subq_1.c2) else VALUES
-- 382030049
(
          subq_1.c2) end
        ) else UUID_TO_BIN
-- 1398496345
(
      coalesce((select ttt from students3)
          ,
        (select ttt from students3)
          ),
      case when subq_1.c1 >
-- 392816597
 coalesce(subq_1.c1,
            subq_1.c1) then VALUES
-- 382030049
(
          subq_1.c2) else VALUES
-- 382030049
(
          subq_1.c2) end
        ) end
     ||
-- 183775171
 null