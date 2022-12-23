WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0
  from 
    (select  
            ref_0.student_id as c0, 
            ref_0.student_id3 as c1, 
            ref_0.student_id as c2, 
            ref_0.student_id as c3, 
            ref_0.student_id3 as c4, 
            ref_0.student_id as c5
          from 
            students as ref_0
          where (select ttt from students3)
               ||
-- 1617876982
 (select ttt from students3)
              ) as subq_0
      right join (select  
            ref_2.ttt as c0, 
            ref_1.xxxxxxxx as c1, 
            ref_2.student_id4 as c2, 
            69 as c3, 
            ref_1.student_id4 as c4, 
            ref_2.ttt as c5, 
            ref_2.student_id4 as c6, 
            ref_2.student_id4 as c7, 
            ref_1.xxxxxxxx as c8, 
            ref_1.ttt as c9, 
            ref_2.student_id4 as c10, 
            ref_1.ttt as c11
          from 
            students3 as ref_1
              inner join students3 as ref_2
              on (ref_1.ttt = ref_2.ttt )
          where (ref_2.xxxxxxxx <=
-- 2113903881
 ref_1.student_id4) 
            or (1 &&
-- 1610120709
 ref_2.xxxxxxxx)) as subq_1
      on (subq_1.c3 !=
-- 35005211
 subq_1.c8)
  where subq_1.c8 <=
-- 2113903881
 subq_0.c1), 

jennifer_1 AS (select  
    ref_3.student_id as c0
  from 
    students as ref_3
          left join students as ref_4
                inner join students as ref_5
                on (ref_4.student_id = ref_5.student_id )
              inner join students3 as ref_6
              on (ref_5.student_id = ref_6.student_id4 )
            left join students as ref_7
              left join students3 as ref_8
              on (ref_8.xxxxxxxx OR
-- 159473059
 ref_8.xxxxxxxx)
            on ((1=1))
          on ((1<>1))
        right join (select  
              ref_9.ttt as c0, 
              53 as c1, 
              ref_10.student_id as c2, 
              4 as c3, 
              ref_10.student_id2 as c4, 
              ref_10.student_id as c5, 
              ref_9.ttt as c6, 
              ref_10.student_id3 as c7, 
              ref_9.xxxxxxxx as c8, 
              ref_9.student_id4 as c9, 
              ref_10.student_id2 as c10, 
              ref_10.student_id as c11, 
              ref_10.student_id3 as c12, 
              ref_9.ttt as c13, 
              ref_9.xxxxxxxx as c14, 
              ref_9.ttt as c15
            from 
              students3 as ref_9
                left join students as ref_10
                on (ref_9.student_id4 = ref_10.student_id )
            where (select ttt from students3)
                 MOD
-- 410409117
 ref_9.ttt) as subq_2
        on (ref_8.ttt OR
-- 1314218593
 subq_2.c15)
      left join (select  
            ref_11.ttt as c0, 
            ref_11.ttt as c1
          from 
            students3 as ref_11
          where ref_11.student_id4 is not NULL) as subq_3
      on ((((1=1)) 
            and (subq_3.c1 MOD
-- 1175526309
 ref_3.student_id)) 
          or ((select student_id3 from students)
               is NULL))
  where ref_4.student_id MOD
-- 1276673168
 subq_2.c10), 

jennifer_2 AS (select  
    ref_12.ttt as c0
  from 
    students3 as ref_12
  where ref_12.xxxxxxxx &&
-- 1255179497
 ref_12.ttt), 

jennifer_3 AS (select  
    ref_13.student_id4 as c0, 
    ref_13.xxxxxxxx as c1, 
    ref_13.student_id4 as c2
  from 
    students3 as ref_13
  where (1=1))
select  
    ref_22.c0 as c0
  from 
    (select  
            ref_16.student_id4 as c0
          from 
            students3 as ref_14
              inner join students3 as ref_15
                inner join students3 as ref_16
                on (ref_16.student_id4 |
-- 29777560
 ref_15.student_id4)
              on (EXISTS (
                  select  
                      ref_15.xxxxxxxx as c0, 
                      ref_16.student_id4 as c1, 
                      ref_15.ttt as c2, 
                      ref_17.c0 as c3, 
                      70 as c4
                    from 
                      jennifer_1 as ref_17
                    where EXISTS (
                      select  
                          ref_18.student_id3 as c0, 
                          ref_17.c0 as c1, 
                          ref_16.xxxxxxxx as c2, 
                          ref_16.xxxxxxxx as c3, 
                          (select student_id from students)
                             as c4, 
                          ref_17.c0 as c5, 
                          ref_14.student_id4 as c6
                        from 
                          students as ref_18
                        where (select ttt from students3)
                             !=
-- 1804289383
 (select ttt from students3)
                            )))
          where EXISTS (
            select  
                ref_16.ttt as c0
              from 
                jennifer_2 as ref_19
              where ref_16.ttt is NULL)) as subq_4
      left join (select  
                ref_20.c0 as c0, 
                ref_20.c0 as c1, 
                ref_20.c0 as c2, 
                ref_20.c0 as c3, 
                ref_20.c0 as c4, 
                ref_20.c0 as c5, 
                ref_20.c0 as c6, 
                ref_20.c0 as c7, 
                (select student_id4 from students3)
                   as c8, 
                ref_20.c0 as c9, 
                ref_20.c0 as c10, 
                ref_20.c0 as c11, 
                ref_20.c0 as c12, 
                ref_20.c0 as c13, 
                ref_20.c0 as c14, 
                ref_20.c0 as c15, 
                ref_20.c0 as c16, 
                ref_20.c0 as c17, 
                ref_20.c0 as c18, 
                ref_20.c0 as c19, 
                ref_20.c0 as c20
              from 
                jennifer_1 as ref_20
              where ref_20.c0 <=
-- 1238433452
 (select xxxxxxxx from students3)
                  ) as subq_5
          left join jennifer_2 as ref_21
          on (ref_21.c0 is not NULL)
        inner join jennifer_1 as ref_22
        on (subq_5.c5 XOR
-- 1001089438
 subq_5.c16)
      on (EXISTS (
          select  
              ref_24.c0 as c0, 
              ref_25.student_id3 as c1, 
              ref_22.c0 as c2, 
              subq_4.c0 as c3
            from 
              jennifer_1 as ref_23
                inner join jennifer_0 as ref_24
                  inner join students as ref_25
                  on (ref_21.c0 is NULL)
                on (ref_21.c0 %
-- 1059961393
 ref_21.c0)
            where ((((ref_21.c0 /
-- 771151432
 ref_21.c0) 
                    and (subq_5.c8 /
-- 1605908235
 ref_21.c0)) 
                  and (ref_21.c0 LIKE
-- 860516127
 subq_5.c18)) 
                and (96 &
-- 1411549676
 (select xxxxxxxx from students3)
                    )) 
              and (null |
-- 409544918
 (select xxxxxxxx from students3)
                  )))
  where nullif((select xxxxxxxx from students3)
        ,
      VALUES
-- 103827878
(
        subq_5.c5)) |
-- 151519934
 ref_21.c0
