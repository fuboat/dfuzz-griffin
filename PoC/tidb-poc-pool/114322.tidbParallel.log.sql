select  
  case when 10 *
-- 1231192379
 subq_1.c1 then ref_0.student_id else ref_0.student_id end
     as c0, 
  coalesce(coalesce(ref_1.student_id3,
      ref_1.student_id3),
    ref_1.student_id) as c1, 
  ref_1.student_id3 as c2, 
  ref_1.student_id3 as c3, 
  ref_1.student_id as c4, 
  ref_0.student_id2 as c5, 
  subq_1.c1 as c6, 
  ref_1.student_id3 as c7, 
  ref_1.student_id as c8
from 
  students as ref_0
      left join students as ref_1
      on (ref_0.student_id2 = ref_1.student_id )
    inner join (select  
          subq_0.c9 as c0, 
          subq_0.c5 as c1
        from 
          (select  
                ref_2.xxxxxxxx as c0, 
                ref_2.xxxxxxxx as c1, 
                ref_2.student_id4 as c2, 
                ref_2.xxxxxxxx as c3, 
                ref_2.student_id4 as c4, 
                ref_2.student_id4 as c5, 
                ref_2.xxxxxxxx as c6, 
                (select student_id from students)
                   as c7, 
                ref_2.student_id4 as c8, 
                ref_2.ttt as c9, 
                ref_2.ttt as c10, 
                ref_2.student_id4 as c11
              from 
                students3 as ref_2
              where ref_2.ttt =
-- 697517721
 ref_2.student_id4) as subq_0
        where subq_0.c9 ||
-- 1502781486
 subq_0.c0) as subq_1
    on (case when (1<>1) then VALUES
-- 761267672
(
            subq_1.c0) else VALUES
-- 761267672
(
            subq_1.c0) end
           /
-- 1351797369
 case when ref_1.student_id3 is not NULL then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          )
where subq_1.c0 AND
-- 1679895436
 nullif(case when (((1=1)) 
          and (subq_1.c0 <=
-- 1977648522
 null)) 
        or (subq_1.c0 !=
-- 596516649
 case when EXISTS (
              select  
                  subq_1.c0 as c0, 
                  subq_1.c0 as c1, 
                  subq_1.c0 as c2, 
                  ref_3.student_id3 as c3, 
                  ref_0.student_id2 as c4, 
                  ref_1.student_id3 as c5, 
                  ref_0.student_id2 as c6, 
                  subq_1.c0 as c7
                from 
                  students as ref_3
                where ((EXISTS (
                      select  
                          ref_1.student_id3 as c0, 
                          ref_1.student_id2 as c1, 
                          ref_0.student_id2 as c2, 
                          ref_3.student_id2 as c3, 
                          ref_3.student_id3 as c4, 
                          ref_4.student_id3 as c5, 
                          ref_4.student_id2 as c6, 
                          subq_1.c1 as c7, 
                          ref_3.student_id as c8, 
                          subq_1.c1 as c9, 
                          ref_4.student_id3 as c10, 
                          ref_0.student_id as c11
                        from 
                          students as ref_4
                        where (select student_id4 from students3)
                             <
-- 722308542
 ref_0.student_id2)) 
                    or (null >=
-- 255789528
 ref_3.student_id2)) 
                  and (ref_0.student_id3 =
-- 846811127
 subq_1.c0)) then null else null end
            ) then LEAST
-- 1127167744
(
        case when (select xxxxxxxx from students3)
               *
-- 350322227
 (select xxxxxxxx from students3)
               then nullif(null,
            (select xxxxxxxx from students3)
              ) else nullif(null,
            (select xxxxxxxx from students3)
              ) end
          ,
        subq_1.c0) else LEAST
-- 1127167744
(
        case when (select xxxxxxxx from students3)
               *
-- 350322227
 (select xxxxxxxx from students3)
               then nullif(null,
            (select xxxxxxxx from students3)
              ) else nullif(null,
            (select xxxxxxxx from students3)
              ) end
          ,
        subq_1.c0) end
      ,
    repeat
-- 841834532
(
      (select student_id from students)
        ,
      ref_0.student_id))