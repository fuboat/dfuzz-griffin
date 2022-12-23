select  
  ref_15.student_id3 as c0, 
  ref_6.ttt as c1, 
  ref_16.student_id2 as c2
from 
  students as ref_0
    left join (select  
            ref_1.xxxxxxxx as c0, 
            ref_3.student_id2 as c1
          from 
            students3 as ref_1
              inner join students as ref_2
                inner join students as ref_3
                on ((1=1))
              on (ref_1.student_id4 = ref_2.student_id )
          where ref_1.ttt OR
-- 1369602726
 ref_3.student_id3) as subq_0
      inner join students as ref_4
            inner join students as ref_5
              left join students3 as ref_6
              on (ref_5.student_id = ref_6.student_id4 )
            on (ref_4.student_id >=
-- 1277849958
 ref_6.xxxxxxxx)
          inner join students3 as ref_7
                left join students as ref_8
                  inner join students3 as ref_9
                  on (ref_8.student_id3 MOD
-- 410409117
 43)
                on ((((ref_8.student_id is not NULL) 
                        or (((ref_7.xxxxxxxx LIKE
-- 70636429
 ref_9.ttt) 
                            or (ref_7.ttt *
-- 160051528
 ref_7.ttt)) 
                          and (ref_7.student_id4 is NULL))) 
                      or ((1=1))) 
                    and (ref_7.student_id4 MOD
-- 1175526309
 ref_9.xxxxxxxx))
              inner join students3 as ref_10
              on (ref_9.ttt <=
-- 1037127828
 ref_9.ttt)
            inner join students3 as ref_11
            on (ref_11.xxxxxxxx =
-- 1414829150
 ref_7.ttt)
          on (ref_10.xxxxxxxx =
-- 619054081
 ref_10.xxxxxxxx)
        inner join students as ref_12
              inner join students as ref_13
              on (21 <
-- 1398295499
 ref_12.student_id2)
            inner join students3 as ref_14
                left join students as ref_15
                on (ref_15.student_id3 =
-- 260401255
 ref_14.ttt)
              inner join students as ref_16
              on ((select student_id from students)
                     XOR
-- 959372260
 ref_14.ttt)
            on (ref_12.student_id2 = ref_14.student_id4 )
          right join students3 as ref_17
              right join students3 as ref_18
              on (ref_18.student_id4 ||
-- 927376882
 ref_18.xxxxxxxx)
            right join students as ref_19
                inner join students3 as ref_20
                on (((ref_20.xxxxxxxx ||
-- 1421186593
 49) 
                      and ((ref_20.ttt LIKE
-- 1498617647
 ref_20.xxxxxxxx) 
                        and (ref_19.student_id3 &&
-- 2007905771
 ref_20.xxxxxxxx))) 
                    and ((1=1)))
              left join students3 as ref_21
              on (ref_21.xxxxxxxx ||
-- 2143124030
 ref_20.ttt)
            on (ref_17.ttt = ref_21.ttt )
          on (ref_14.student_id4 OR
-- 358532290
 ref_18.ttt)
        on (((1<>1)) 
            and (ref_19.student_id2 is NULL))
      on ((select student_id from students)
             OR
-- 1386418627
 ref_17.xxxxxxxx)
    on (ref_0.student_id3 = ref_12.student_id )
where ref_12.student_id2 MOD
-- 1780172261
 JSON_UNQUOTE
-- 2100598388
(
    case when ref_11.xxxxxxxx <>
-- 1943327684
 ref_18.ttt then ref_21.xxxxxxxx else ref_21.xxxxxxxx end
      )