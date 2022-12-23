select  
  case when subq_0.c2 >
-- 1145580777
 ref_4.student_id then ref_2.student_id3 else ref_2.student_id3 end
     as c0, 
  nullif(ref_2.student_id3,
    subq_0.c6) as c1, 
  case when subq_0.c5 <>
-- 1217290176
 BIN_TO_UUID
-- 1765963502
(
        subq_1.c1,
        ref_2.student_id) then coalesce((select ttt from students3)
        ,
      subq_1.c1) else coalesce((select ttt from students3)
        ,
      subq_1.c1) end
     as c2, 
  case when ref_2.student_id is not NULL then subq_1.c1 else subq_1.c1 end
     as c3, 
  subq_0.c7 as c4, 
  ref_4.student_id2 as c5, 
  subq_0.c10 as c6, 
  44 as c7, 
  subq_0.c8 as c8, 
  ref_5.xxxxxxxx as c9, 
  subq_0.c11 as c10, 
  ref_2.student_id2 as c11, 
  round
-- 1882954411
(
    subq_0.c3,
    ref_3.ttt) as c12
from 
  (select  
          ref_0.student_id as c0, 
          (select student_id3 from students)
             as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id3 as c5, 
          ref_0.student_id3 as c6, 
          ref_0.student_id3 as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id3 as c10, 
          ref_0.student_id2 as c11, 
          ref_0.student_id as c12
        from 
          students as ref_0
        where ref_0.student_id2 ||
-- 89495988
 ref_0.student_id3) as subq_0
    left join (select  
              ref_1.ttt as c0, 
              ref_1.ttt as c1, 
              ref_1.student_id4 as c2, 
              ref_1.xxxxxxxx as c3, 
              (select xxxxxxxx from students3)
                 as c4
            from 
              students3 as ref_1
            where (1<>1)) as subq_1
        left join students as ref_2
          right join students3 as ref_3
          on ((ref_3.xxxxxxxx ||
-- 755337121
 ref_3.xxxxxxxx) 
              or ((ref_3.ttt ^
-- 882931519
 (select ttt from students3)
                    ) 
                and (((1<>1)) 
                  or (ref_2.student_id3 |
-- 487436217
 ref_2.student_id))))
        on (((1<>1)) 
            or ((subq_1.c4 !=
-- 1082489669
 subq_1.c2) 
              or (subq_1.c4 &
-- 347188233
 subq_1.c4)))
      left join students as ref_4
        inner join students3 as ref_5
        on (ref_5.xxxxxxxx OR
-- 23194568
 ref_5.ttt)
      on ((1=1))
    on (ref_3.ttt *
-- 1696009183
 VALUES
-- 1711990299
(
          ref_5.xxxxxxxx))
where ((subq_1.c2 is NULL) 
    or (nullif(subq_1.c1,
        subq_1.c0) &&
-- 542347435
 MD5
-- 601395371
(
        case when ((ref_2.student_id3 is NULL) 
              and (subq_0.c8 <
-- 1792534373
 subq_1.c3)) 
            or (((ref_2.student_id2 <>
-- 1217290176
 subq_1.c1) 
                or (EXISTS (
                  select  
                      ref_3.xxxxxxxx as c0, 
                      ref_3.ttt as c1
                    from 
                      students3 as ref_8
                    where EXISTS (
                      select  
                          subq_1.c1 as c0, 
                          ref_2.student_id2 as c1
                        from 
                          students3 as ref_9
                        where (select ttt from students3)
                             >
-- 1222609302
 subq_1.c0)))) 
              or (subq_0.c3 LIKE
-- 193030291
 ref_5.xxxxxxxx)) then subq_0.c9 else subq_0.c9 end
          ))) 
  or (((ref_2.student_id /
-- 1334282987
 ref_3.xxxxxxxx) 
      and (coalesce(subq_1.c3,
          subq_1.c3) !=
-- 1022055332
 subq_1.c4)) 
    or (subq_1.c3 <
-- 2123472891
 subq_1.c4))