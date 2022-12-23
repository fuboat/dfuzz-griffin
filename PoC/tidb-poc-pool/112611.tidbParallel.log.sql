WITH 
jennifer_0 AS (select  
    subq_0.c8 as c0, 
    coalesce(ref_2.student_id2,
      UPPER
-- 1427268337
(
        nullif(subq_0.c2,
          subq_0.c5))) as c1, 
    ref_2.student_id as c2, 
    ref_3.student_id3 as c3, 
    subq_0.c7 as c4, 
    ref_3.student_id3 as c5, 
    ref_4.student_id as c6
  from 
    students as ref_0
        inner join (select  
                ref_1.student_id4 as c0, 
                ref_1.student_id4 as c1, 
                ref_1.ttt as c2, 
                ref_1.student_id4 as c3, 
                ref_1.student_id4 as c4, 
                (select ttt from students3)
                   as c5, 
                ref_1.student_id4 as c6, 
                (select student_id2 from students)
                   as c7, 
                ref_1.student_id4 as c8, 
                ref_1.ttt as c9
              from 
                students3 as ref_1
              where (1=1)) as subq_0
          inner join students as ref_2
            inner join students as ref_3
            on (null AND
-- 955748206
 null)
          on (((subq_0.c5 *
-- 2057670554
 subq_0.c5) 
                or ((subq_0.c9 *
-- 708104364
 (select xxxxxxxx from students3)
                      ) 
                  or (null <=
-- 713763099
 subq_0.c1))) 
              and (subq_0.c9 &&
-- 1035835864
 subq_0.c7))
        on (ref_2.student_id is not NULL)
      right join students as ref_4
      on (((ref_2.student_id3 is not NULL) 
            and ((ref_3.student_id3 >
-- 1994633576
 null) 
              and ((1<>1)))) 
          or ((select xxxxxxxx from students3)
               =
-- 1321695808
 ref_0.student_id))
  where (concat
-- 821318514
(
        ref_0.student_id) MOD
-- 2122459671
 POW
-- 991044435
(
        (select xxxxxxxx from students3)
          ,
        null)) 
    or (subq_0.c8 XOR
-- 1704479794
 (select xxxxxxxx from students3)
        ))
select  
    ref_8.student_id4 as c0, 
    ref_6.ttt as c1
  from 
    students as ref_5
          inner join students3 as ref_6
            inner join students as ref_7
                inner join students3 as ref_8
                on (ref_7.student_id = ref_8.student_id4 )
              inner join students3 as ref_9
              on (ref_8.ttt = ref_9.ttt )
            on (ref_8.ttt *
-- 1069155990
 81)
          on (ref_6.student_id4 ^
-- 172012557
 ref_8.xxxxxxxx)
        right join students3 as ref_10
            right join students3 as ref_11
            on (ref_10.ttt = ref_11.ttt )
          right join (select  
                ref_13.c3 as c0, 
                ref_13.c0 as c1, 
                ref_12.c3 as c2, 
                ref_12.c6 as c3, 
                ref_12.c5 as c4, 
                ref_12.c0 as c5, 
                ref_13.c3 as c6
              from 
                jennifer_0 as ref_12
                  left join jennifer_0 as ref_13
                  on (null <
-- 1585070518
 ref_13.c0)
              where null ||
-- 341849571
 (select xxxxxxxx from students3)
                  ) as subq_1
          on (ref_11.xxxxxxxx <
-- 1585070518
 subq_1.c4)
        on ((1=1))
      inner join (select  
            ref_14.c0 as c0
          from 
            jennifer_0 as ref_14
          where (null ^
-- 487384217
 null) 
            and (ref_14.c3 =
-- 1443341830
 (select xxxxxxxx from students3)
                )) as subq_2
      on (ref_6.xxxxxxxx !=
-- 1927654692
 ref_5.student_id2)
  where ref_6.ttt /
-- 230170370
 VALUES
-- 79976094
(
      ref_10.ttt)
