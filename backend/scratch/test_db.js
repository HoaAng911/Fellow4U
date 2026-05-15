const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

async function test() {
  try {
    console.log('Testing database connection...');
    const count = await prisma.trip.count();
    console.log('Connection successful. Trip count:', count);
  } catch (error) {
    console.error('Connection failed!');
    console.error('Error Code:', error.code);
    console.error('Error Message:', error.message);
  } finally {
    await prisma.$disconnect();
  }
}

test();
