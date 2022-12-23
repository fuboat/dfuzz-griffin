select  
  subq_0.c3 as c0, 
  subq_0.c4 as c1, 
  case when ((subq_1.c4 is not NULL) 
        or (76 MOD
-- 2004504234
 subq_1.c5)) 
      or (subq_1.c3 !=
-- 336465782
 (select ttt from students3)
          ) then subq_0.c4 else subq_0.c4 end
     as c2
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id2 as c4
        from 
          students as ref_0
        where (select ttt from students3)
             *
-- 378409503
 (select ttt from students3)
            ) as subq_0
    inner join (select  
          ref_6.student_id as c0, 
          ref_6.student_id3 as c1, 
          ref_1.student_id2 as c2, 
          ref_4.xxxxxxxx as c3, 
          ref_1.student_id3 as c4, 
          ref_2.student_id as c5
        from 
          students as ref_1
              right join students as ref_2
                  left join students as ref_3
                  on ((null *
-- 378409503
 (select ttt from students3)
                          ) 
                      and ((select ttt from students3)
                           >
-- 1566288819
 null))
                left join students3 as ref_4
                  left join students as ref_5
                  on (ref_4.ttt AND
-- 552910253
 ref_4.ttt)
                on (ref_2.student_id3 = ref_5.student_id )
              on (ref_4.xxxxxxxx |
-- 1392740049
 ref_1.student_id2)
            right join students as ref_6
            on ((ref_4.ttt <>
-- 260152959
 55) 
                and ((1=1)))
        where null OR
-- 1541027284
 ref_4.xxxxxxxx) as subq_1
    on (subq_0.c3 = subq_1.c0 )
where VALUES
-- 1851329519
(
    subq_1.c3) =
-- 382697713
 case when (subq_0.c0 is NULL) 
      or ((select ttt from students3)
           &&
-- 1194953865
 subq_1.c3) then case when (subq_1.c3 |
-- 29777560
 null) 
        or (subq_1.c3 ^
-- 1655035325
 subq_1.c2) then case when subq_1.c4 %
-- 149798315
 TIMESTAMP
-- 340573924
(
            (select ttt from students3)
              ) then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when subq_1.c4 %
-- 149798315
 TIMESTAMP
-- 340573924
(
            (select ttt from students3)
              ) then (select ttt from students3)
           else (select ttt from students3)
           end
         end
       else case when (subq_1.c3 |
-- 29777560
 null) 
        or (subq_1.c3 ^
-- 1655035325
 subq_1.c2) then case when subq_1.c4 %
-- 149798315
 TIMESTAMP
-- 340573924
(
            (select ttt from students3)
              ) then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when subq_1.c4 %
-- 149798315
 TIMESTAMP
-- 340573924
(
            (select ttt from students3)
              ) then (select ttt from students3)
           else (select ttt from students3)
           end
         end
       end
    