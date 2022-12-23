select  
  coalesce(subq_1.c1,
    case when (1<>1) then subq_1.c3 else subq_1.c3 end
      ) as c0, 
  case when MAKEDATE
-- 1235892837
(
        SUBDATE
-- 128242134
(
          (select ttt from students3)
            ,
          subq_1.c0),
        subq_1.c3) >
-- 1834612208
 subq_0.c1 then subq_1.c3 else subq_1.c3 end
     as c1
from 
  (select  
          ref_3.xxxxxxxx as c0, 
          (select student_id from students)
             as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_2.xxxxxxxx as c3
        from 
          students3 as ref_0
                inner join students3 as ref_1
                on (((ref_1.ttt !=
-- 1790189902
 ref_0.xxxxxxxx) 
                      and (ref_1.ttt *
-- 1539519354
 ref_1.student_id4)) 
                    or (ref_0.student_id4 LIKE
-- 1198035466
 ref_0.student_id4))
              right join students3 as ref_2
              on (ref_0.xxxxxxxx >=
-- 933769743
 ref_2.ttt)
            right join students3 as ref_3
            on (ref_2.xxxxxxxx is not NULL)
        where ref_2.ttt XOR
-- 193030291
 VALUES
-- 1244721844
(
            ref_2.xxxxxxxx)) as subq_0
    left join (select  
          ref_5.student_id3 as c0, 
          35 as c1, 
          ref_4.student_id3 as c2, 
          ref_5.student_id2 as c3
        from 
          students as ref_4
            inner join students as ref_5
            on ((select xxxxxxxx from students3)
                   %
-- 1090087033
 null)
        where ref_4.student_id2 &&
-- 2064209420
 null) as subq_1
    on (subq_0.c2 *
-- 1135304773
 null)
where case when subq_0.c0 ^
-- 1609388440
 subq_0.c1 then (select ttt from students3)
       else (select ttt from students3)
       end
     &
-- 83716390
 FORMAT_BYTES
-- 899455405
(
    null)