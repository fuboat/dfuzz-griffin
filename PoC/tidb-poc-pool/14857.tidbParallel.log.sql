select  
  (select student_id4 from students3)
     as c0, 
  case when (select ttt from students3)
         >=
-- 320029027
 ref_1.student_id then ref_2.student_id else ref_2.student_id end
     as c1, 
  case when ref_0.student_id2 ||
-- 284549449
 nullif((select ttt from students3)
          ,
        (select ttt from students3)
          ) then ref_0.student_id3 else ref_0.student_id3 end
     as c2, 
  ref_0.student_id3 as c3, 
  ref_2.student_id2 as c4, 
  ref_0.student_id as c5, 
  case when case when EXISTS (
          select  
              ref_1.student_id2 as c0
            from 
              students3 as ref_3
                right join students as ref_4
                on (ref_4.student_id <>
-- 1389822840
 ref_3.ttt)
            where ref_2.student_id3 >=
-- 581174679
 ref_3.xxxxxxxx) then null else null end
         %
-- 635103546
 ref_0.student_id2 then case when ref_2.student_id2 ^
-- 1545471647
 case when (select xxxxxxxx from students3)
               ^
-- 408273395
 (select xxxxxxxx from students3)
               then ref_0.student_id3 else ref_0.student_id3 end
           then ref_2.student_id else ref_2.student_id end
       else case when ref_2.student_id2 ^
-- 1545471647
 case when (select xxxxxxxx from students3)
               ^
-- 408273395
 (select xxxxxxxx from students3)
               then ref_0.student_id3 else ref_0.student_id3 end
           then ref_2.student_id else ref_2.student_id end
       end
     as c6, 
  ref_1.student_id2 as c7, 
  ref_0.student_id2 as c8
from 
  students as ref_0
    left join students as ref_1
      inner join students as ref_2
      on ((((ref_1.student_id MOD
-- 212240185
 (select xxxxxxxx from students3)
                  ) 
              and ((select ttt from students3)
                   *
-- 276088183
 (select xxxxxxxx from students3)
                  )) 
            or (null %
-- 1909621712
 null)) 
          or ((1=1)))
    on (ref_1.student_id2 AND
-- 1007277511
 ref_0.student_id3)
where case when CONCAT_WS
-- 1801196390
(
        log
-- 1017691254
(
          ref_0.student_id,
          null),
        ref_2.student_id2) |
-- 760546734
 ref_1.student_id then case when (select ttt from students3)
           ^
-- 1125471113
 ref_1.student_id3 then LEFT
-- 873424099
(
        VALUES
-- 1427512427
(
          ref_1.student_id2),
        (select xxxxxxxx from students3)
          ) else LEFT
-- 873424099
(
        VALUES
-- 1427512427
(
          ref_1.student_id2),
        (select xxxxxxxx from students3)
          ) end
       else case when (select ttt from students3)
           ^
-- 1125471113
 ref_1.student_id3 then LEFT
-- 873424099
(
        VALUES
-- 1427512427
(
          ref_1.student_id2),
        (select xxxxxxxx from students3)
          ) else LEFT
-- 873424099
(
        VALUES
-- 1427512427
(
          ref_1.student_id2),
        (select xxxxxxxx from students3)
          ) end
       end
     >=
-- 278291761
 (select ttt from students3)
    