select  
  subq_2.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_2.c6 as c3, 
  subq_0.c0 as c4, 
  nullif(case when ref_0.student_id2 >=
-- 1645911225
 null then subq_2.c7 else subq_2.c7 end
      ,
    ref_0.student_id2) as c5, 
  subq_2.c1 as c6
from 
  students as ref_0
      left join (select  
            ref_1.student_id3 as c0
          from 
            students as ref_1
          where (select xxxxxxxx from students3)
               AND
-- 2112778398
 null) as subq_0
      on (((select ttt from students3)
               LIKE
-- 1999701161
 (select ttt from students3)
              ) 
          or ((ref_0.student_id2 is NULL) 
            or ((select ttt from students3)
                 &
-- 56054364
 subq_0.c0)))
    left join (select  
          subq_1.c1 as c0, 
          (select student_id from students)
             as c1, 
          subq_1.c2 as c2, 
          subq_1.c1 as c3, 
          case when subq_1.c1 %
-- 1735477699
 75 then subq_1.c2 else subq_1.c2 end
             as c4, 
          subq_1.c0 as c5, 
          subq_1.c1 as c6, 
          50 as c7
        from 
          (select  
                ref_2.student_id4 as c0, 
                ref_2.student_id4 as c1, 
                ref_2.ttt as c2
              from 
                students3 as ref_2
              where (ref_2.ttt ^
-- 491944264
 ref_2.student_id4) 
                and (ref_2.ttt =
-- 1177787814
 ref_2.xxxxxxxx)) as subq_1
        where (1=1)) as subq_2
    on (ref_0.student_id = subq_2.c0 )
where nullif(VALUES
-- 282222754
(
      subq_0.c0),
    case when (YEAR
-- 953401014
(
            subq_2.c2) !=
-- 684714733
 subq_0.c0) 
        and ((subq_2.c2 <=
-- 1909757532
 null) 
          and ((1<>1))) then case when subq_2.c1 >
-- 605419535
 subq_2.c5 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when subq_2.c1 >
-- 605419535
 subq_2.c5 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
      ) &&
-- 674087531
 log
-- 2142326223
(
    encode
-- 1245690016
(
      case when subq_0.c0 is not NULL then case when (subq_2.c1 >=
-- 1638341203
 subq_2.c2) 
            and (null =
-- 951238812
 subq_2.c2) then case when ref_0.student_id3 LIKE
-- 1031625998
 subq_2.c4 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when ref_0.student_id3 LIKE
-- 1031625998
 subq_2.c4 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
           else case when (subq_2.c1 >=
-- 1638341203
 subq_2.c2) 
            and (null =
-- 951238812
 subq_2.c2) then case when ref_0.student_id3 LIKE
-- 1031625998
 subq_2.c4 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when ref_0.student_id3 LIKE
-- 1031625998
 subq_2.c4 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
           end
        ,
      (select xxxxxxxx from students3)
        ),
    subq_2.c2)