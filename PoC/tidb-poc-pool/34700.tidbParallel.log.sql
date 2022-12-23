select  
  case when case when case when (1<>1) then null else null end
             XOR
-- 993967637
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
         LIKE
-- 1739000681
 MOD
-- 472562275
(
        subq_1.c0,
        case when null >=
-- 2118421993
 subq_1.c0 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) then case when case when (select ttt from students3)
               ^
-- 1152645729
 null then subq_1.c0 else subq_1.c0 end
           LIKE
-- 1328104339
 case when subq_1.c0 =
-- 1070575321
 subq_1.c0 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           then subq_1.c0 else subq_1.c0 end
       else case when case when (select ttt from students3)
               ^
-- 1152645729
 null then subq_1.c0 else subq_1.c0 end
           LIKE
-- 1328104339
 case when subq_1.c0 =
-- 1070575321
 subq_1.c0 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           then subq_1.c0 else subq_1.c0 end
       end
     as c0, 
  TO_DAYS
-- 7047983
(
    case when (subq_1.c0 is not NULL) 
        or (((1=1)) 
          and (subq_1.c0 ||
-- 151519934
 null)) then (select ttt from students3)
         else (select ttt from students3)
         end
      ) as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4
from 
  (select  
        ref_1.student_id3 as c0
      from 
        students3 as ref_0
            left join students as ref_1
            on (ref_1.student_id2 AND
-- 661761152
 null)
          left join (select  
                ref_2.student_id as c0, 
                ref_2.student_id2 as c1, 
                ref_2.student_id3 as c2, 
                ref_2.student_id3 as c3, 
                ref_2.student_id3 as c4, 
                ref_2.student_id3 as c5
              from 
                students as ref_2
              where null *
-- 378409503
 null) as subq_0
          on (subq_0.c2 MOD
-- 1900553541
 ref_0.ttt)
      where (ref_0.ttt >=
-- 1857962504
 (select xxxxxxxx from students3)
            ) 
        and (EXISTS (
          select  
              subq_0.c4 as c0, 
              subq_0.c5 as c1, 
              ref_3.student_id2 as c2, 
              ref_3.student_id2 as c3, 
              ref_1.student_id2 as c4, 
              (select student_id3 from students)
                 as c5, 
              ref_1.student_id2 as c6, 
              ref_0.ttt as c7, 
              ref_1.student_id as c8
            from 
              students as ref_3
            where ref_0.ttt !=
-- 1649760492
 ref_0.xxxxxxxx))) as subq_1
where ((subq_1.c0 is NULL) 
    or (((coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ) LIKE
-- 1192707556
 (select ttt from students3)
            ) 
        or (null %
-- 635723058
 case when ((select xxxxxxxx from students3)
                   =
-- 846811127
 subq_1.c0) 
              and (EXISTS (
                select  
                    ref_4.student_id as c0, 
                    ref_4.student_id2 as c1, 
                    ref_4.student_id as c2
                  from 
                    students as ref_4
                  where EXISTS (
                    select  
                        subq_1.c0 as c0, 
                        subq_1.c0 as c1, 
                        ref_5.ttt as c2, 
                        subq_1.c0 as c3, 
                        ref_5.student_id4 as c4, 
                        ref_5.ttt as c5, 
                        ref_5.xxxxxxxx as c6, 
                        ref_5.student_id4 as c7, 
                        subq_1.c0 as c8, 
                        (select student_id2 from students)
                           as c9
                      from 
                        students3 as ref_5
                      where EXISTS (
                        select  
                            (select student_id2 from students)
                               as c0, 
                            ref_6.xxxxxxxx as c1, 
                            ref_4.student_id as c2, 
                            40 as c3, 
                            31 as c4, 
                            ref_6.student_id4 as c5
                          from 
                            students3 as ref_6
                          where ref_4.student_id <
-- 496987743
 null)))) then (select ttt from students3)
               else (select ttt from students3)
               end
            )) 
      and (subq_1.c0 is not NULL))) 
  and ((((EXISTS (
          select  
              ref_7.xxxxxxxx as c0
            from 
              students3 as ref_7
            where ref_7.xxxxxxxx XOR
-- 993967637
 (select student_id4 from students3)
                )) 
        or ((1=1))) 
      and (case when EXISTS (
            select  
                ref_8.student_id as c0, 
                ref_8.student_id as c1
              from 
                students as ref_8
              where (select ttt from students3)
                   <
-- 165344818
 (select student_id4 from students3)
                  ) then VALUES
-- 2050211136
(
            subq_1.c0) else VALUES
-- 2050211136
(
            subq_1.c0) end
           &
-- 1984210012
 subq_1.c0)) 
    or (EXISTS (
      select  
          ref_10.student_id as c0, 
          (select student_id from students)
             as c1, 
          ref_12.student_id3 as c2
        from 
          students as ref_9
            right join students as ref_10
                right join students3 as ref_11
                on (ref_10.student_id3 = ref_11.student_id4 )
              left join students as ref_12
              on ((select xxxxxxxx from students3)
                     ||
-- 1124311574
 ref_11.student_id4)
            on (ref_11.ttt &&
-- 1376710097
 ref_9.student_id)
        where (1=1))))