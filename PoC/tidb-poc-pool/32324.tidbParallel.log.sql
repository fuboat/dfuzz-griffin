select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  bit_length
-- 1533193837
(
    case when subq_0.c0 is NULL then null else null end
      ) as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  (select ttt from students3)
     as c8, 
  case when coalesce(70,
        case when (select student_id4 from students3)
               &&
-- 1610120709
 null then (select student_id from students)
             else (select student_id from students)
             end
          ) >=
-- 1908518808
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
     as c9
from 
  (select  
        ref_1.ttt as c0
      from 
        students3 as ref_0
          right join students3 as ref_1
            right join students3 as ref_2
            on ((1<>1))
          on ((1=1))
      where ref_2.xxxxxxxx ^
-- 1707746139
 ref_2.student_id4) as subq_0
where case when (select xxxxxxxx from students3)
         *
-- 155324914
 coalesce(VALUES
-- 146266066
(
          subq_0.c0),
        77) then case when 75 <
-- 968338082
 case when ((select student_id from students)
                 !=
-- 35005211
 (select xxxxxxxx from students3)
                ) 
            and ((select student_id4 from students3)
                 &
-- 752392754
 (select student_id from students)
                ) then coalesce((select student_id4 from students3)
              ,
            (select student_id from students)
              ) else coalesce((select student_id4 from students3)
              ,
            (select student_id from students)
              ) end
           then case when 21 /
-- 1884661237
 subq_0.c0 then null else null end
         else case when 21 /
-- 1884661237
 subq_0.c0 then null else null end
         end
       else case when 75 <
-- 968338082
 case when ((select student_id from students)
                 !=
-- 35005211
 (select xxxxxxxx from students3)
                ) 
            and ((select student_id4 from students3)
                 &
-- 752392754
 (select student_id from students)
                ) then coalesce((select student_id4 from students3)
              ,
            (select student_id from students)
              ) else coalesce((select student_id4 from students3)
              ,
            (select student_id from students)
              ) end
           then case when 21 /
-- 1884661237
 subq_0.c0 then null else null end
         else case when 21 /
-- 1884661237
 subq_0.c0 then null else null end
         end
       end
     LIKE
-- 672655340
 (select student_id4 from students3)
    