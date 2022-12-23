select  
  ref_8.student_id4 as c0, 
  case when (1=1) then nullif(ref_7.student_id2,
      subq_1.c6) else nullif(ref_7.student_id2,
      subq_1.c6) end
     as c1, 
  subq_1.c7 as c2, 
  JSON_REMOVE
-- 61535680
(
    ref_3.xxxxxxxx,
    ref_2.student_id3) as c3, 
  ref_6.student_id3 as c4
from 
  (select  
            (select student_id4 from students3)
               as c0, 
            ref_1.xxxxxxxx as c1, 
            ref_0.student_id4 as c2, 
            ref_1.ttt as c3, 
            9 as c4, 
            ref_0.student_id4 as c5
          from 
            students3 as ref_0
              inner join students3 as ref_1
              on (ref_0.ttt = ref_1.ttt )
          where ref_1.xxxxxxxx |
-- 524133589
 ref_1.xxxxxxxx) as subq_0
      left join students as ref_2
          right join students3 as ref_3
          on (ref_3.xxxxxxxx *
-- 350322227
 ref_3.xxxxxxxx)
        right join students as ref_4
          inner join students3 as ref_5
            left join students as ref_6
                left join students as ref_7
                on ((select xxxxxxxx from students3)
                       XOR
-- 1190668363
 null)
              inner join students3 as ref_8
              on ((ref_8.xxxxxxxx AND
-- 1473144500
 ref_6.student_id) 
                  and (ref_8.xxxxxxxx LIKE
-- 672655340
 ref_8.student_id4))
            on (((ref_7.student_id |
-- 358984857
 ref_8.ttt) 
                  or ((((ref_8.xxxxxxxx <=
-- 2113903881
 ref_8.student_id4) 
                        and (ref_6.student_id3 is NULL)) 
                      or (ref_7.student_id2 !=
-- 1365180540
 ref_7.student_id3)) 
                    or ((select student_id2 from students)
                         is not NULL))) 
                and (ref_8.ttt *
-- 200747796
 ref_8.xxxxxxxx))
          on (ref_4.student_id = ref_8.student_id4 )
        on (ref_4.student_id &
-- 1411549676
 ref_5.xxxxxxxx)
      on ((ref_5.xxxxxxxx is NULL) 
          or (((ref_7.student_id is not NULL) 
              or (ref_4.student_id3 <>
-- 1069755936
 ref_6.student_id3)) 
            or (((ref_8.ttt /
-- 653468858
 subq_0.c1) 
                or (((select student_id from students)
                       ^
-- 1280631491
 ref_8.ttt) 
                  and (ref_8.xxxxxxxx is NULL))) 
              and ((subq_0.c3 <
-- 480298490
 ref_8.student_id4) 
                and (ref_8.xxxxxxxx is not NULL)))))
    inner join (select  
          ref_10.student_id as c0, 
          ref_9.student_id2 as c1, 
          (select student_id from students)
             as c2, 
          coalesce(ref_10.student_id2,
            (select student_id from students)
              ) as c3, 
          ref_10.student_id as c4, 
          ref_10.student_id3 as c5, 
          ref_10.student_id3 as c6, 
          ref_9.student_id2 as c7, 
          ref_9.student_id3 as c8, 
          ref_10.student_id as c9, 
          ref_10.student_id3 as c10, 
          ref_10.student_id as c11
        from 
          students as ref_9
            inner join students as ref_10
            on (ref_9.student_id2 = ref_10.student_id )
        where null <>
-- 1850952926
 case when (select xxxxxxxx from students3)
                 /
-- 1432114613
 null then null else null end
            ) as subq_1
    on ((select student_id4 from students3)
           MOD
-- 696947386
 subq_0.c1)
where (ref_7.student_id2 is NULL) 
  or (VALUES
-- 571876647
(
      subq_1.c8) ^
-- 427355115
 ref_5.xxxxxxxx)