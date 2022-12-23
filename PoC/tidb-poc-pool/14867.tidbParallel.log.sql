select  
  subq_0.c1 as c0, 
  95 as c1, 
  case when (select ttt from students3)
         <=
-- 1447267605
 (select ttt from students3)
         then subq_0.c1 else subq_0.c1 end
     as c2, 
  case when subq_0.c1 is not NULL then subq_0.c1 else subq_0.c1 end
     as c3, 
  subq_0.c1 as c4
from 
  (select  
        LOG
-- 327529462
(
          ref_2.student_id3) as c0, 
        case when ref_1.ttt AND
-- 1315209188
 ref_1.xxxxxxxx then ref_3.student_id4 else ref_3.student_id4 end
           as c1
      from 
        students3 as ref_0
              right join students3 as ref_1
              on (ref_0.student_id4 = ref_1.student_id4 )
            inner join students as ref_2
            on (ref_1.student_id4 = ref_2.student_id )
          left join students3 as ref_3
          on ((1=1))
      where ref_1.ttt is not NULL) as subq_0
where case when (1=1) then case when ((select xxxxxxxx from students3)
             /
-- 352118606
 subq_0.c1) 
        and (((1<>1)) 
          and (null %
-- 1100661313
 null)) then nullif(case when subq_0.c1 >
-- 1927495994
 (select ttt from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        (select xxxxxxxx from students3)
          ) else nullif(case when subq_0.c1 >
-- 1927495994
 (select ttt from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        (select xxxxxxxx from students3)
          ) end
       else case when ((select xxxxxxxx from students3)
             /
-- 352118606
 subq_0.c1) 
        and (((1<>1)) 
          and (null %
-- 1100661313
 null)) then nullif(case when subq_0.c1 >
-- 1927495994
 (select ttt from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        (select xxxxxxxx from students3)
          ) else nullif(case when subq_0.c1 >
-- 1927495994
 (select ttt from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        (select xxxxxxxx from students3)
          ) end
       end
     &
-- 855636226
 STR_TO_DATE
-- 1509887186
(
    floor
-- 1447528627
(
      nullif(case when (select xxxxxxxx from students3)
               <=
-- 1431419379
 null then null else null end
          ,
        (select xxxxxxxx from students3)
          )),
    case when case when subq_0.c1 >
-- 1858721860
 null then null else null end
           MOD
-- 1297893529
 nullif(case when subq_0.c1 <>
-- 1953443376
 (select student_id from students)
                 then null else null end
            ,
          (select xxxxxxxx from students3)
            ) then VALUES
-- 1942739003
(
        subq_0.c1) else VALUES
-- 1942739003
(
        subq_0.c1) end
      )