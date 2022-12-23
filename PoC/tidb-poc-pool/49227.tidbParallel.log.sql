select  
  ref_2.student_id3 as c0, 
  ref_2.student_id2 as c1, 
  ref_2.student_id as c2, 
  subq_0.c0 as c3, 
  case when ((ref_2.student_id3 &
-- 397461481
 subq_0.c0) 
        and (ref_2.student_id3 |
-- 2005944460
 (select xxxxxxxx from students3)
            )) 
      and ((77 is NULL) 
        or ((ref_2.student_id2 is NULL) 
          and ((select student_id from students)
               is not NULL))) then ref_2.student_id else ref_2.student_id end
     as c4, 
  ref_2.student_id3 as c5, 
  ref_2.student_id2 as c6, 
  subq_0.c0 as c7
from 
  (select  
          62 as c0
        from 
          students as ref_0
            right join students as ref_1
            on (null |
-- 243678075
 (select xxxxxxxx from students3)
                  )
        where WEIGHT_STRING
-- 1355128121
(
            null) =
-- 1798003979
 null) as subq_0
    left join students as ref_2
    on (EXISTS (
        select  
            ref_4.xxxxxxxx as c0
          from 
            students as ref_3
              inner join students3 as ref_4
              on (null *
-- 674087531
 ref_4.xxxxxxxx)
          where (ref_4.xxxxxxxx <>
-- 17170620
 ref_3.student_id) 
            or (ref_4.ttt <=
-- 1016536753
 ref_4.xxxxxxxx)))
where case when nullif(ref_2.student_id2,
        ref_2.student_id) ||
-- 65934396
 case when null &&
-- 1077829877
 null then null else null end
         then case when ref_2.student_id2 !=
-- 1072616468
 case when ((select ttt from students3)
                 /
-- 2091115381
 null) 
            and (null >=
-- 1724694082
 ref_2.student_id3) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           then coalesce(case when ref_2.student_id2 is NULL then null else null end
          ,
        null) else coalesce(case when ref_2.student_id2 is NULL then null else null end
          ,
        null) end
       else case when ref_2.student_id2 !=
-- 1072616468
 case when ((select ttt from students3)
                 /
-- 2091115381
 null) 
            and (null >=
-- 1724694082
 ref_2.student_id3) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           then coalesce(case when ref_2.student_id2 is NULL then null else null end
          ,
        null) else coalesce(case when ref_2.student_id2 is NULL then null else null end
          ,
        null) end
       end
     <
-- 213576803
 case when ((ref_2.student_id3 is not NULL) 
        or (ref_2.student_id3 is not NULL)) 
      and ((1=1)) then case when VALUES
-- 1077277188
(
          subq_0.c0) <
-- 1445913373
 coalesce((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) then ref_2.student_id else ref_2.student_id end
       else case when VALUES
-- 1077277188
(
          subq_0.c0) <
-- 1445913373
 coalesce((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) then ref_2.student_id else ref_2.student_id end
       end
    