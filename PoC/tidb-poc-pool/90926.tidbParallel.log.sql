select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2
from 
  (select  
        ref_8.student_id2 as c0, 
        case when 29 LIKE
-- 1213302451
 ref_7.ttt then ref_8.student_id2 else ref_8.student_id2 end
           as c1
      from 
        students3 as ref_0
                right join students as ref_1
                  inner join students as ref_2
                  on ((1<>1))
                on (ref_0.ttt <
-- 2002144529
 ref_2.student_id)
              left join students3 as ref_3
                left join students as ref_4
                on ((1<>1))
              on (EXISTS (
                  select  
                      ref_2.student_id as c0, 
                      ref_3.xxxxxxxx as c1, 
                      ref_0.ttt as c2, 
                      ref_2.student_id3 as c3, 
                      ref_5.xxxxxxxx as c4, 
                      ref_5.ttt as c5, 
                      ref_4.student_id3 as c6, 
                      ref_2.student_id as c7, 
                      ref_3.ttt as c8, 
                      ref_0.student_id4 as c9
                    from 
                      students3 as ref_5
                    where (select student_id from students)
                         ^
-- 243678075
 null))
            right join students3 as ref_6
              right join students3 as ref_7
              on (ref_6.xxxxxxxx = ref_7.xxxxxxxx )
            on (ref_4.student_id2 /
-- 670406819
 (select ttt from students3)
                  )
          right join students as ref_8
          on (ref_1.student_id = ref_8.student_id )
      where ref_0.ttt LIKE
-- 1738912494
 ref_7.ttt) as subq_0
where case when subq_0.c1 is not NULL then SUBTIME
-- 219940086
(
      SHA2
-- 693856841
(
        nullif(subq_0.c0,
          subq_0.c0),
        subq_0.c0),
      (select ttt from students3)
        ) else SUBTIME
-- 219940086
(
      SHA2
-- 693856841
(
        nullif(subq_0.c0,
          subq_0.c0),
        subq_0.c0),
      (select ttt from students3)
        ) end
     &&
-- 237123558
 case when case when subq_0.c0 is not NULL then subq_0.c0 else subq_0.c0 end
         /
-- 670406819
 VALUES
-- 1976594918
(
        subq_0.c0) then case when case when subq_0.c0 *
-- 468358023
 subq_0.c1 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           OR
-- 2134627803
 null then coalesce(case when (((1<>1)) 
              or (subq_0.c1 is NULL)) 
            or (null |
-- 1005555898
 null) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        ADDDATE
-- 1002809090
(
          (select ttt from students3)
            ,
          STR_TO_DATE
-- 2108815380
(
            subq_0.c0,
            subq_0.c0))) else coalesce(case when (((1<>1)) 
              or (subq_0.c1 is NULL)) 
            or (null |
-- 1005555898
 null) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        ADDDATE
-- 1002809090
(
          (select ttt from students3)
            ,
          STR_TO_DATE
-- 2108815380
(
            subq_0.c0,
            subq_0.c0))) end
       else case when case when subq_0.c0 *
-- 468358023
 subq_0.c1 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           OR
-- 2134627803
 null then coalesce(case when (((1<>1)) 
              or (subq_0.c1 is NULL)) 
            or (null |
-- 1005555898
 null) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        ADDDATE
-- 1002809090
(
          (select ttt from students3)
            ,
          STR_TO_DATE
-- 2108815380
(
            subq_0.c0,
            subq_0.c0))) else coalesce(case when (((1<>1)) 
              or (subq_0.c1 is NULL)) 
            or (null |
-- 1005555898
 null) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        ADDDATE
-- 1002809090
(
          (select ttt from students3)
            ,
          STR_TO_DATE
-- 2108815380
(
            subq_0.c0,
            subq_0.c0))) end
       end
    