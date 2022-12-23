select  
  case when case when subq_2.c16 is NULL then case when ((select student_id from students)
                 MOD
-- 372323083
 subq_1.c1) 
            or ((subq_0.c1 =
-- 1754192367
 subq_2.c11) 
              and (subq_1.c1 |
-- 1450222877
 subq_1.c1)) then subq_0.c9 else subq_0.c9 end
           else case when ((select student_id from students)
                 MOD
-- 372323083
 subq_1.c1) 
            or ((subq_0.c1 =
-- 1754192367
 subq_2.c11) 
              and (subq_1.c1 |
-- 1450222877
 subq_1.c1)) then subq_0.c9 else subq_0.c9 end
           end
         |
-- 38789998
 (select student_id from students)
         then subq_2.c21 else subq_2.c21 end
     as c0, 
  case when (select ttt from students3)
         *
-- 999461524
 subq_1.c1 then subq_1.c3 else subq_1.c3 end
     as c1, 
  subq_1.c2 as c2, 
  subq_0.c8 as c3, 
  subq_0.c6 as c4, 
  subq_0.c7 as c5, 
  subq_1.c1 as c6, 
  subq_0.c0 as c7, 
  coalesce(nullif(subq_0.c9,
      subq_2.c9),
    subq_0.c4) as c8, 
  subq_2.c8 as c9, 
  GREATEST
-- 1689149569
(
    subq_1.c1,
    subq_0.c7) as c10, 
  subq_2.c1 as c11, 
  case when case when (subq_1.c1 !=
-- 1301331100
 subq_2.c19) 
          or (subq_1.c1 <=
-- 1217576665
 subq_1.c1) then subq_1.c1 else subq_1.c1 end
         <
-- 450389065
 null then subq_1.c1 else subq_1.c1 end
     as c12, 
  (select student_id4 from students3)
     as c13, 
  subq_2.c12 as c14, 
  case when subq_1.c1 AND
-- 1487552972
 subq_2.c25 then subq_0.c3 else subq_0.c3 end
     as c15, 
  subq_0.c9 as c16, 
  subq_2.c17 as c17, 
  subq_0.c2 as c18
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id3 as c1, 
            (select student_id3 from students)
               as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id2 as c4, 
            ref_0.student_id2 as c5, 
            ref_0.student_id2 as c6, 
            ref_0.student_id2 as c7, 
            ref_0.student_id2 as c8, 
            61 as c9
          from 
            students as ref_0
          where (select xxxxxxxx from students3)
               /
-- 1071091462
 null) as subq_0
      right join (select  
            ref_2.student_id4 as c0, 
            ref_2.xxxxxxxx as c1, 
            ref_1.student_id as c2, 
            ref_1.student_id as c3
          from 
            students as ref_1
              right join students3 as ref_2
              on ((ref_2.xxxxxxxx MOD
-- 87695465
 (select ttt from students3)
                      ) 
                  or (ref_2.xxxxxxxx <>
-- 365140543
 null))
          where (ref_2.student_id4 <
-- 2030039552
 ref_1.student_id) 
            or ((ref_2.xxxxxxxx /
-- 1071091462
 ref_2.xxxxxxxx) 
              and ((((ref_2.xxxxxxxx <
-- 450389065
 ref_2.ttt) 
                    and ((ref_1.student_id2 /
-- 524322535
 ref_1.student_id) 
                      or ((1=1)))) 
                  or ((ref_2.xxxxxxxx <
-- 2005746148
 ref_1.student_id2) 
                    and (EXISTS (
                      select  
                          ref_2.student_id4 as c0, 
                          ref_1.student_id3 as c1, 
                          ref_3.student_id3 as c2, 
                          ref_3.student_id as c3
                        from 
                          students as ref_3
                        where ref_2.xxxxxxxx MOD
-- 2135852044
 ref_2.xxxxxxxx)))) 
                and (ref_2.ttt OR
-- 2110210955
 ref_2.xxxxxxxx)))) as subq_1
      on (subq_0.c7 = subq_1.c0 )
    right join (select  
          ref_6.student_id as c0, 
          ref_6.student_id3 as c1, 
          ref_4.student_id as c2, 
          ref_5.student_id3 as c3, 
          ref_6.student_id as c4, 
          ref_6.student_id2 as c5, 
          nullif(ref_7.student_id2,
            39) as c6, 
          ref_5.student_id2 as c7, 
          ref_5.student_id as c8, 
          ref_6.student_id2 as c9, 
          ref_6.student_id3 as c10, 
          ref_7.student_id2 as c11, 
          ref_4.student_id as c12, 
          ref_4.student_id as c13, 
          ref_4.student_id2 as c14, 
          ref_7.student_id3 as c15, 
          ref_5.student_id3 as c16, 
          ref_7.student_id2 as c17, 
          ref_7.student_id2 as c18, 
          ref_4.student_id3 as c19, 
          case when ref_7.student_id3 is NULL then ref_4.student_id3 else ref_4.student_id3 end
             as c20, 
          18 as c21, 
          ref_6.student_id3 as c22, 
          ref_7.student_id3 as c23, 
          ref_6.student_id3 as c24, 
          ref_7.student_id as c25, 
          ref_6.student_id3 as c26, 
          42 as c27, 
          95 as c28, 
          ref_7.student_id3 as c29, 
          ref_5.student_id as c30, 
          ref_6.student_id2 as c31, 
          ref_7.student_id2 as c32, 
          ref_7.student_id2 as c33
        from 
          students as ref_4
            inner join students as ref_5
                left join students as ref_6
                on (null !=
-- 1645032918
 (select xxxxxxxx from students3)
                      )
              right join students as ref_7
              on ((select xxxxxxxx from students3)
                     *
-- 1987631206
 (select ttt from students3)
                    )
            on (ref_4.student_id = ref_7.student_id )
        where ref_4.student_id ||
-- 1310147914
 ref_5.student_id3) as subq_2
    on (subq_0.c3 = subq_2.c0 )
where ((1=1)) 
  or ((((1<>1)) 
      and (subq_1.c1 >=
-- 30341871
 subq_1.c1)) 
    or ((VALUES
-- 899325737
(
          subq_1.c1) !=
-- 1094653886
 subq_2.c20) 
      or (subq_1.c1 <>
-- 517401392
 subq_1.c1)))