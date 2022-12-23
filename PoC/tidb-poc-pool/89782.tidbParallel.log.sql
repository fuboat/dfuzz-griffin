select  
  subq_0.c0 as c0, 
  (select student_id from students)
     as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6
from 
  (select  
        ref_2.ttt as c0, 
        ref_1.xxxxxxxx as c1
      from 
        students as ref_0
          left join students3 as ref_1
            left join students3 as ref_2
              right join students as ref_3
              on (EXISTS (
                  select  
                      ref_2.ttt as c0
                    from 
                      students as ref_4
                    where (EXISTS (
                        select  
                            ref_5.student_id3 as c0, 
                            ref_4.student_id3 as c1, 
                            ref_5.student_id as c2, 
                            ref_3.student_id2 as c3, 
                            ref_3.student_id as c4
                          from 
                            students as ref_5
                          where (1=1))) 
                      and (ref_3.student_id2 &&
-- 695630512
 ref_2.xxxxxxxx)))
            on (ref_2.ttt !=
-- 278410533
 ref_2.student_id4)
          on (ref_1.xxxxxxxx <
-- 160370627
 ref_1.ttt)
      where (select xxxxxxxx from students3)
           /
-- 1980263431
 case when EXISTS (
            select  
                ref_3.student_id3 as c0, 
                ref_6.xxxxxxxx as c1, 
                ref_2.xxxxxxxx as c2, 
                ref_1.student_id4 as c3, 
                ref_2.xxxxxxxx as c4, 
                ref_0.student_id2 as c5, 
                ref_6.student_id4 as c6, 
                ref_2.xxxxxxxx as c7, 
                ref_0.student_id2 as c8
              from 
                students3 as ref_6
              where ((ref_6.xxxxxxxx |
-- 1090924387
 ref_1.xxxxxxxx) 
                  or (ref_2.xxxxxxxx &&
-- 1807181353
 ref_3.student_id3)) 
                or (((1<>1)) 
                  or (((ref_6.student_id4 =
-- 2004850422
 ref_6.xxxxxxxx) 
                      and (ref_0.student_id |
-- 1715845809
 ref_3.student_id)) 
                    and (((ref_0.student_id2 %
-- 84538075
 ref_6.student_id4) 
                        or (ref_2.xxxxxxxx ^
-- 1694518525
 ref_2.xxxxxxxx)) 
                      and (((ref_2.ttt is not NULL) 
                          or (ref_3.student_id !=
-- 865529339
 (select ttt from students3)
                              )) 
                        or (ref_1.xxxxxxxx ^
-- 1694518525
 ref_1.xxxxxxxx)))))) then null else null end
          ) as subq_0
where subq_0.c0 /
-- 1140551921
 case when (coalesce((select student_id from students)
            ,
          29) %
-- 84538075
 (select student_id from students)
          ) 
      and ((4 |
-- 1715845809
 VALUES
-- 177590282
(
            subq_0.c1)) 
        and (((((1<>1)) 
              or (((1=1)) 
                and (subq_0.c0 <>
-- 1990268425
 subq_0.c0))) 
            or (10 >
-- 986627193
 subq_0.c1)) 
          or (subq_0.c1 is not NULL))) then case when (18 ||
-- 1270820277
 41) 
        or (subq_0.c0 is not NULL) then STR_TO_DATE
-- 1008491352
(
        subq_0.c0,
        52) else STR_TO_DATE
-- 1008491352
(
        subq_0.c0,
        52) end
       else case when (18 ||
-- 1270820277
 41) 
        or (subq_0.c0 is not NULL) then STR_TO_DATE
-- 1008491352
(
        subq_0.c0,
        52) else STR_TO_DATE
-- 1008491352
(
        subq_0.c0,
        52) end
       end
    