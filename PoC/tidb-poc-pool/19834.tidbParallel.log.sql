select  
  subq_1.c6 as c0, 
  ref_0.student_id2 as c1, 
  ref_0.student_id as c2, 
  100 as c3, 
  ref_0.student_id2 as c4, 
  subq_1.c2 as c5, 
  ref_0.student_id2 as c6, 
  subq_1.c1 as c7
from 
  students as ref_0
    left join (select  
          58 as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2, 
          subq_0.c0 as c3, 
          subq_0.c0 as c4, 
          subq_0.c0 as c5, 
          subq_0.c0 as c6
        from 
          (select  
                ref_1.student_id2 as c0
              from 
                students as ref_1
              where (((((select ttt from students3)
                           %
-- 1613179049
 (select xxxxxxxx from students3)
                          ) 
                      and ((1=1))) 
                    or (null LIKE
-- 867470845
 33)) 
                  or ((select ttt from students3)
                       !=
-- 527173330
 (select xxxxxxxx from students3)
                      )) 
                or (null |
-- 1257846523
 ref_1.student_id)) as subq_0
        where subq_0.c0 /
-- 1463615976
 subq_0.c0) as subq_1
    on (case when (subq_1.c2 &
-- 156067213
 null) 
            or ((subq_1.c5 is NULL) 
              and (EXISTS (
                select  
                    ref_2.student_id3 as c0, 
                    ref_2.student_id as c1, 
                    subq_1.c5 as c2, 
                    subq_1.c4 as c3
                  from 
                    students as ref_2
                  where null >
-- 1070611706
 (select ttt from students3)
                      ))) then case when (select xxxxxxxx from students3)
                 OR
-- 1253402995
 null then null else null end
             else case when (select xxxxxxxx from students3)
                 OR
-- 1253402995
 null then null else null end
             end
           <=
-- 718168466
 case when null |
-- 1133348630
 null then subq_1.c1 else subq_1.c1 end
          )
where subq_1.c3 /
-- 1522199795
 case when JSON_REMOVE
-- 1149344037
(
        (select ttt from students3)
          ,
        case when (select ttt from students3)
               &
-- 2117355617
 (select ttt from students3)
               then VALUES
-- 1391401717
(
            ref_0.student_id) else VALUES
-- 1391401717
(
            ref_0.student_id) end
          ) |
-- 1017353594
 (select ttt from students3)
         then case when (null >=
-- 788743283
 coalesce(null,
            null)) 
        and ((subq_1.c5 %
-- 239427342
 (select xxxxxxxx from students3)
              ) 
          or ((EXISTS (
              select  
                  subq_1.c4 as c0, 
                  ref_4.ttt as c1, 
                  ref_4.ttt as c2, 
                  subq_1.c2 as c3, 
                  ref_4.student_id4 as c4, 
                  (select student_id3 from students)
                     as c5, 
                  ref_4.student_id4 as c6, 
                  ref_4.ttt as c7, 
                  ref_0.student_id3 as c8, 
                  ref_0.student_id as c9
                from 
                  students3 as ref_4
                where EXISTS (
                  select  
                      ref_0.student_id2 as c0, 
                      subq_1.c4 as c1, 
                      ref_0.student_id2 as c2, 
                      ref_5.xxxxxxxx as c3, 
                      ref_0.student_id2 as c4, 
                      72 as c5
                    from 
                      students3 as ref_5
                    where ref_5.ttt /
-- 85389608
 ref_5.student_id4))) 
            and (ref_0.student_id !=
-- 1569123006
 (select ttt from students3)
                ))) then case when null |
-- 1133348630
 null then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when null |
-- 1133348630
 null then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
       else case when (null >=
-- 788743283
 coalesce(null,
            null)) 
        and ((subq_1.c5 %
-- 239427342
 (select xxxxxxxx from students3)
              ) 
          or ((EXISTS (
              select  
                  subq_1.c4 as c0, 
                  ref_4.ttt as c1, 
                  ref_4.ttt as c2, 
                  subq_1.c2 as c3, 
                  ref_4.student_id4 as c4, 
                  (select student_id3 from students)
                     as c5, 
                  ref_4.student_id4 as c6, 
                  ref_4.ttt as c7, 
                  ref_0.student_id3 as c8, 
                  ref_0.student_id as c9
                from 
                  students3 as ref_4
                where EXISTS (
                  select  
                      ref_0.student_id2 as c0, 
                      subq_1.c4 as c1, 
                      ref_0.student_id2 as c2, 
                      ref_5.xxxxxxxx as c3, 
                      ref_0.student_id2 as c4, 
                      72 as c5
                    from 
                      students3 as ref_5
                    where ref_5.ttt /
-- 85389608
 ref_5.student_id4))) 
            and (ref_0.student_id !=
-- 1569123006
 (select ttt from students3)
                ))) then case when null |
-- 1133348630
 null then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when null |
-- 1133348630
 null then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
       end
    