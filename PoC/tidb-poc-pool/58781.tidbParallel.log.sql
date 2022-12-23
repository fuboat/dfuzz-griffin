select  
  ref_7.student_id2 as c0, 
  ref_10.student_id4 as c1, 
  subq_0.c12 as c2, 
  case when ref_6.student_id4 is not NULL then ref_11.ttt else ref_11.ttt end
     as c3, 
  ref_0.xxxxxxxx as c4, 
  ref_0.xxxxxxxx as c5, 
  ref_0.student_id4 as c6
from 
  students3 as ref_0
        inner join (select  
              ref_1.student_id as c0, 
              (select ttt from students3)
                 as c1, 
              ref_1.student_id as c2, 
              ref_1.student_id3 as c3, 
              ref_1.student_id as c4, 
              ref_1.student_id2 as c5, 
              ref_1.student_id2 as c6, 
              ref_1.student_id2 as c7, 
              14 as c8, 
              ref_1.student_id2 as c9, 
              ref_1.student_id as c10, 
              ref_1.student_id as c11, 
              ref_1.student_id2 as c12, 
              ref_1.student_id as c13, 
              ref_1.student_id2 as c14, 
              ref_1.student_id3 as c15, 
              ref_1.student_id3 as c16
            from 
              students as ref_1
            where null /
-- 1062526110
 (select ttt from students3)
                ) as subq_0
        on (ref_0.xxxxxxxx AND
-- 195678776
 subq_0.c10)
      right join students3 as ref_2
          inner join students3 as ref_3
          on (ref_3.xxxxxxxx <=
-- 129900479
 ref_2.student_id4)
        inner join students as ref_4
              right join students3 as ref_5
              on ((((1=1)) 
                    or (null >
-- 1336772066
 ref_4.student_id)) 
                  or (ref_5.ttt LIKE
-- 44495950
 ref_5.ttt))
            left join students3 as ref_6
              inner join students as ref_7
              on ((ref_6.ttt %
-- 1023421465
 ref_6.student_id4) 
                  or (ref_7.student_id2 ||
-- 1667961344
 ref_7.student_id2))
            on ((1=1))
          left join students as ref_8
              left join students3 as ref_9
              on ((1=1))
            right join students3 as ref_10
              inner join students3 as ref_11
                inner join students as ref_12
                  inner join students as ref_13
                  on (null &
-- 1756996798
 (select xxxxxxxx from students3)
                        )
                on (ref_11.student_id4 MOD
-- 1099722045
 null)
              on (ref_10.xxxxxxxx ||
-- 556655069
 ref_10.ttt)
            on (ref_13.student_id3 XOR
-- 1983971853
 ref_11.student_id4)
          on (ref_5.student_id4 = ref_13.student_id )
        on (ref_13.student_id2 |
-- 1355136414
 ref_10.xxxxxxxx)
      on (ref_13.student_id3 is not NULL)
    right join (select  
          ref_14.student_id3 as c0
        from 
          students as ref_14
        where ref_14.student_id2 XOR
-- 1913338638
 (select xxxxxxxx from students3)
            ) as subq_1
    on ((subq_0.c5 =
-- 2001621158
 ref_5.xxxxxxxx) 
        and ((1=1)))
where VALUES
-- 1384525171
(
    ref_10.xxxxxxxx) >
-- 1479214144
 ref_5.xxxxxxxx