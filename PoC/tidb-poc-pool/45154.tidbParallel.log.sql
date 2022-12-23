WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c1 as c1, 
    subq_0.c2 as c2, 
    subq_0.c1 as c3, 
    subq_0.c0 as c4
  from 
    (select distinct 
          ref_2.student_id3 as c0, 
          ref_5.student_id4 as c1, 
          ref_2.student_id2 as c2
        from 
          students as ref_0
                right join students as ref_1
                on (null /
-- 1476153275
 (select xxxxxxxx from students3)
                      )
              right join students as ref_2
                right join students as ref_3
                on (null <>
-- 1472713773
 null)
              on ((select student_id from students)
                     XOR
-- 941804289
 null)
            left join students as ref_4
              right join students3 as ref_5
              on (ref_4.student_id &&
-- 894429689
 ref_5.ttt)
            on (ref_0.student_id3 = ref_4.student_id )
        where ref_5.student_id4 /
-- 1605908235
 ref_4.student_id) as subq_0
  where (1<>1)), 

jennifer_1 AS (select  
    ref_6.student_id2 as c0, 
    ref_6.student_id2 as c1, 
    case when ref_6.student_id is not NULL then ref_6.student_id3 else ref_6.student_id3 end
       as c2, 
    ref_6.student_id as c3, 
    ref_6.student_id as c4, 
    ref_6.student_id as c5
  from 
    students as ref_6
  where (1<>1))
select  
    subq_2.c10 as c0, 
    subq_1.c1 as c1, 
    subq_1.c0 as c2, 
    subq_1.c2 as c3, 
    subq_2.c0 as c4, 
    subq_1.c1 as c5, 
    subq_2.c7 as c6, 
    subq_2.c13 as c7, 
    coalesce(subq_1.c0,
      subq_2.c3) as c8, 
    JSON_REMOVE
-- 479834853
(
      subq_2.c13,
      subq_2.c8) as c9, 
    subq_1.c2 as c10, 
    subq_2.c2 as c11, 
    subq_2.c5 as c12, 
    subq_2.c0 as c13, 
    subq_2.c1 as c14, 
    subq_1.c2 as c15
  from 
    (select  
            ref_8.student_id3 as c0, 
            ref_8.student_id as c1, 
            ref_7.xxxxxxxx as c2
          from 
            students3 as ref_7
              right join students as ref_8
              on (ref_7.student_id4 = ref_8.student_id )
          where 11 is not NULL) as subq_1
      right join (select  
            ref_9.xxxxxxxx as c0, 
            ref_9.ttt as c1, 
            (select student_id2 from students)
               as c2, 
            ref_9.student_id4 as c3, 
            ref_9.ttt as c4, 
            ref_9.student_id4 as c5, 
            ref_9.xxxxxxxx as c6, 
            ref_9.ttt as c7, 
            ref_9.ttt as c8, 
            ref_9.xxxxxxxx as c9, 
            ref_9.xxxxxxxx as c10, 
            ref_9.xxxxxxxx as c11, 
            ref_9.ttt as c12, 
            ref_9.ttt as c13, 
            ref_9.xxxxxxxx as c14, 
            ref_9.xxxxxxxx as c15, 
            ref_9.student_id4 as c16
          from 
            students3 as ref_9
          where ((((1=1)) 
                and (((29 >=
-- 1023457753
 ref_9.xxxxxxxx) 
                    and ((ref_9.xxxxxxxx AND
-- 1144278050
 ref_9.student_id4) 
                      or (ref_9.xxxxxxxx XOR
-- 470591100
 ref_9.student_id4))) 
                  and ((((1=1)) 
                      or (83 ^
-- 410228794
 ref_9.ttt)) 
                    or (null =
-- 296864819
 ref_9.xxxxxxxx)))) 
              or ((ref_9.ttt !=
-- 1957747793
 ref_9.student_id4) 
                or (EXISTS (
                  select  
                      ref_9.xxxxxxxx as c0
                    from 
                      students3 as ref_10
                    where ref_9.ttt !=
-- 1804289383
 ref_10.ttt)))) 
            and (ref_9.xxxxxxxx &
-- 1469348094
 ref_9.student_id4)) as subq_2
      on (subq_2.c3 ^
-- 1858504292
 subq_2.c6)
  where nullif(VALUES
-- 782630773
(
        subq_2.c6),
      (select xxxxxxxx from students3)
        ) ^
-- 126401947
 subq_2.c16
