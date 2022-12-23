select  
  case when ((((null AND
-- 778070285
 (select xxxxxxxx from students3)
                ) 
            or (((1<>1)) 
              and ((select ttt from students3)
                   &&
-- 260391565
 (select xxxxxxxx from students3)
                  ))) 
          and (null >
-- 1799419879
 ref_1.student_id3)) 
        and (log
-- 1894171251
(
            subq_0.c0,
            (select xxxxxxxx from students3)
              ) !=
-- 1828209943
 null)) 
      or (subq_0.c1 ||
-- 1098809452
 ref_1.student_id3) then subq_0.c1 else subq_0.c1 end
     as c0
from 
  (select  
          68 as c0, 
          ref_0.student_id4 as c1
        from 
          students3 as ref_0
        where (ref_0.xxxxxxxx is not NULL) 
          or ((ref_0.student_id4 ||
-- 1098809452
 ref_0.student_id4) 
            and (ref_0.ttt %
-- 647722663
 ref_0.student_id4))) as subq_0
    right join students as ref_1
    on ((select ttt from students3)
           &&
-- 1755644008
 ref_1.student_id3)
where coalesce(VALUES
-- 1146405071
(
      ref_1.student_id3),
    case when (nullif(null,
            (select xxxxxxxx from students3)
              ) >
-- 1340051498
 (select ttt from students3)
            ) 
        and ((((1<>1)) 
            or (null <=
-- 1284614710
 (select xxxxxxxx from students3)
                )) 
          and ((ref_1.student_id is not NULL) 
            or ((EXISTS (
                select  
                    ref_1.student_id3 as c0, 
                    subq_0.c1 as c1, 
                    (select student_id3 from students)
                       as c2, 
                    subq_0.c1 as c3, 
                    ref_1.student_id as c4, 
                    (select xxxxxxxx from students3)
                       as c5, 
                    ref_2.student_id4 as c6, 
                    ref_1.student_id as c7, 
                    ref_1.student_id2 as c8, 
                    subq_0.c1 as c9, 
                    subq_0.c1 as c10, 
                    ref_2.student_id4 as c11, 
                    ref_1.student_id2 as c12, 
                    ref_1.student_id as c13, 
                    subq_0.c1 as c14, 
                    ref_2.ttt as c15, 
                    (select student_id2 from students)
                       as c16
                  from 
                    students3 as ref_2
                  where (1<>1))) 
              or ((select xxxxxxxx from students3)
                   <=
-- 240263333
 ref_1.student_id3)))) then UUID_TO_BIN
-- 84129877
(
        subq_0.c1,
        case when (select ttt from students3)
               &&
-- 260391565
 (select xxxxxxxx from students3)
               then nullif((select xxxxxxxx from students3)
              ,
            null) else nullif((select xxxxxxxx from students3)
              ,
            null) end
          ) else UUID_TO_BIN
-- 84129877
(
        subq_0.c1,
        case when (select ttt from students3)
               &&
-- 260391565
 (select xxxxxxxx from students3)
               then nullif((select xxxxxxxx from students3)
              ,
            null) else nullif((select xxxxxxxx from students3)
              ,
            null) end
          ) end
      ) XOR
-- 433142383
 null